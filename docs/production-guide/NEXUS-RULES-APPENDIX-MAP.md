# NEXUS-RULES-APPENDIX-MAP — appendix → canonical map & conflict register

**Map ID:** `NEXUS-RULES-APPENDIX-MAP-v1.7`
**Appendix:** `rules/NEXUS-RULES-v1.0.md` (derived extract, non-normative — 194 `R-*` rules)
**Canonical (read in full, hash-verified 2026-12-15 against `rules/SHA256SUMS`, 8/8 OK):** `RULES.md` v0.5 · `00-program-index.md` v0.4 · `01-project-governance.md` v0.1 · `02-architecture.md` v0.2 · `03-performance-engineering.md` v0.2 · `04-security-privacy.md` v0.3 · `05-testing-release.md` v0.1 · `06-repository-protection.md` v0.1 — **all `APPROVED`** (Owner-ratified 2026-12-15, KOMAW / Owner; rule text unchanged from the ratified versions; `SHA256SUMS` regenerated in the same working set). Owner decisions: `rules/OWNER-DECISIONS.md` (`RD-025`…`RD-043`, 2026-12-15).
**Baseline in scope:** root `NEXUS-BASELINE-v1.0.md` **Rev 4** (`2eff379d…`, tracked, `PROPOSED` — not ratified; its §4/§8.1/§15.2 still reflect the pre-`[O]` state until a corrected Rev 5 is issued). `Baseline/[H]/NEXUS-BASELINE-v1.0-Rev5-DRAFT-unadopted.md` (Rev 5 draft, `fc013ded…`, archived `[H]` at `d46365f`, bytes unchanged) is **not adopted** — see §7.3.
**Status:** `PROPOSED` (working map; derived from the canonical rules)
**Date:** 2026-12-15

> **Rule of this file.** `RULES.md` §3 precedence (five layers — confirmed by `RD-026`, `rules/OWNER-DECISIONS.md`): *owner written decision > owner source corpus (Identity v1.2/v1.3, Building Documents, Location, Abuse/Offline, UX ratification) > this program (`RULES.md` + 00–06, `APPROVED`) > technical guide proposals (R2 numbered guide incl. `AGENTS.md`, blueprints, prototype) > repository code (evidence only, never authority).*
> Where the appendix or the baseline disagrees with the canonical rules, **the canonical rules win** — the conflict is recorded in §4, not resolved silently.
> **Owner-stated precedence** is confirmed by `RD-026` (2026-12-15) and is now the text of `RULES.md` §3 and `00`; the former `NEXUS baseline v2.0` layer is removed (`BL-GAP-021`; layer-3 slot declared empty by `RD-041`) and all eight rule files were Owner-ratified `APPROVED` on 2026-12-15. Sections 1–6 are the v1.2/Rev 4 record kept for history; §7 holds the v1.4 corrections; §8 (v1.5) and §9 (v1.6) are kept as history; **§10 (v1.7) is the current controlling state where earlier sections are stale**.

---

## 0. Change log

- **v1.7 (2026-12-15)** — alignment to the ratified rules and `RD-043`: all eight canonical files `APPROVED` (Owner-ratified 2026-12-15, rule text unchanged; `SHA256SUMS` 8/8 OK); `RD-043` records Owner approval of the retention/deletion matrix (`O-2`/`O-4` purge/evidence periods; 3-year tier unbuilt pending legal opinion; `08-SECURITY-PRIVACY.md` not tracked); earlier `PROPOSED` / "still open" wording superseded (§10; §8–§9 kept as history; §3.1, `MAP-C09`, `MAP-C14`, §6 note, §7.3 and the §8–§9 "still open" lines updated or pointed to §10).
- **v1.6 (2026-12-15)** — §2 open-items review: owner decisions `RD-030`…`RD-042` recorded in `rules/OWNER-DECISIONS.md` (App Attest provider, Location §8 residuals, max 10 sessions, gate names, O-1 Premium restore flow, cooldown device-only, iOS sequencing, layer-3 empty, preflight alignment); `00` v0.4 (gate names + preflight block = `RULES.md` §5, `MAP-C17` closed), `RULES.md` v0.5, `04` v0.3 aligned (§9).
- **v1.5 (2026-12-15)** — state alignment after `rules/OWNER-DECISIONS.md` opened: `RD-025` confirmed and copied forward `[O]-01`…`[O]-11`; `RD-026` precedence confirmed and `00`/`RULES.md` §3 fixed; `RD-027` scope hold (Rev 4 §6 excluded from v1); `RD-028` email-OTP removed entirely; `RD-029` jitter period 1 week; rule pointers `[O]-01`/`[O]-03`/`[O]-04`–`05`/`[O]-10` and `RD-027` updated in 00, 02–04, RULES.md §9 and README (§8).
- **v1.4 (2026-12-15)** — **withdraws the v1.3 addendum**; corrects the `[O]` mapping to `NEXUS-BASELINE-v2.0.md` §1A @ `150b52a`; records archived `[O]-08`…`[O]-11` (IDs taken); records the OTP/SMS ruling as `OPEN-RECORD` (no ID); corrects corpus/repo readability; resolves the Rev 4 ↔ Rev 5 file ambiguity (§7).
- **v1.3 (2026-12-15)** — owner decisions addendum. **Withdrawn** — wrong `[O]` mapping, `[O]-08` collision, false readability claims (§7).

### v1.2 change log (kept)

- All six rule files (`02`–`06`) now read in full → **canonical ID map completed** (§2, §3).
- New conflicts recorded: `MAP-C14` … `MAP-C18` (§4).
- Rev 4 of the baseline has been produced applying the twenty amendments of §5.

---

## 1. Canonical rule inventory (rule-ID families)

| File | Rule-ID prefix | MUST rules | Prohibited (`-P`) | Other content |
|---|---|---|---|---|
| `RULES.md` | — (no numbered rules) | — | — | §3 precedence · §4 states + aliases · §5 preflight/report · §6 stop conditions · §7 commit format · §8 change control · §9 deliberate omissions |
| `00-program-index.md` | — (spine) | — | — | Program Direction · how rules connect · rule map · decision states · enforcement levels · **gate sequence** (names/thresholds `PENDING` `C-04`, `O-6`) · conflict matrix · preflight · 8 universal stop conditions |
| `01-project-governance.md` | `GOV` | `GOV-01`…`GOV-10` | `GOV-P1`…`GOV-P5` | §6 ID scheme (`D-xx`, `RD-xx`, `C-xx`, `O-xx`, `GOV-xx`) |
| `02-architecture.md` | `ARC` | `ARC-01`…`ARC-12` | `ARC-P1`…`ARC-P6` | §10 stack change requires closing the decision record first |
| `03-performance-engineering.md` | `PERF` | `PERF-01`…`PERF-16` | `PERF-P1`…`PERF-P7` | §9: numeric sets conflict → **`PENDING`** (`C-04`) |
| `04-security-privacy.md` | `SEC` | `SEC-01`…`SEC-20` | `SEC-P1`…`SEC-P8` | §9: attestation conflict `C-06` `OPEN`; §10 weakening needs a written owner decision |
| `05-testing-release.md` | `REL` | `REL-01`…`REL-18` | `REL-P1`…`REL-P8` | §9: identity tests 1–20 authoritative, 21–35 `[GAP]`; §10 thresholds are owner decisions in the release plan |
| `06-repository-protection.md` | `REPO` | `REPO-01`…`REPO-15` | `REPO-P1`…`REPO-P8` | §8 destructive commands; §10 loosen only in writing |
| **Total** | | **91** | **42** | |

**Citation rule:** appendix IDs (`R-*`) and baseline IDs (`BL-*`) are **not** canonical rule IDs. In commits and PRs cite the canonical ID — `RULES.md` §7 format `<type>(<area>): <what> [<RULE-ID>] [<decision-or-state>]` (e.g. `[PERF-12] [APPROVED]`, `[GOV-08] [PROPOSED]`). A commit that cites no rule is rejected by review.

---

## 2. Appendix group → canonical owning file + canonical IDs

| Appendix group (`R-*`) | Owning file | Canonical IDs that govern it | Note |
|---|---|---|---|
| `R-HARD-*` (hard stops) | `06` | `REPO-01`…`REPO-15`, `REPO-P1`…`REPO-P8`; `00` stop conditions; `RULES.md` §6 | 06 can veto every action |
| `R-INV-*` (INV-01…12, S-01…08) | `01` + `02` | `GOV-01`, `GOV-07`; `ARC-01`, `ARC-02`, `ARC-12` | preservation of existing product = `ARC-01`/`ARC-02`/`ARC-P5` |
| `R-IDN-*` (identity, sessions, tokens) | `04` | `SEC-01`, `SEC-02`, `SEC-03`, `SEC-04`, `SEC-12`; `ARC-03` | owner corpus Identity v1.2/v1.3 is layer 4 (above `AGENTS.md`) |
| `R-PRV-*` (PII, location, analytics) | `04` | `SEC-06`, `SEC-13`, `SEC-14`, `SEC-15`, `SEC-20` | |
| `R-MNY-*` (ledger, pricing, payments) | `04` | `SEC-08`, `SEC-09`, `SEC-10`, `SEC-18` | money lives in 04's trigger row |
| `R-DB-*` (migrations, schema) | `06` + `05` | `REPO-07`, `REPO-08`; `REL-03`; `ARC-07` | migrations & production DB live in 06 |
| `R-API-*` (contracts, pagination, IDOR) | `02` | `ARC-04`, `ARC-05`, `ARC-07`, `ARC-08`, `ARC-09`, `ARC-11`; `SEC-04`, `SEC-07` | contracts before code |
| `R-BLD-*` (toolchain, style, codegen, secrets) | `02` + `06` | `ARC-03`, `ARC-06`, `ARC-07`, `ARC-P6`; `REPO-09`, `REPO-11`; `SEC-11`, `SEC-16` | stack: Rev 4 wrote `C-01 OPEN`; closed by `[O]-01` (§7.1) |
| `R-TST-*` (test levels, suites, E2E) | `05` | `REL-01`…`REL-10`, `REL-14`, `REL-17` | |
| `R-GIT-*` (branches, commits, PR) | `06` | `REPO-04`, `REPO-05`, `REPO-06`, `REPO-11`, `REPO-12`, `REPO-13`; `GOV-08`; `RULES.md` §7 | |
| `R-AGT-*` (preflight, stop, honesty) | `00` | `00` preflight + stop conditions; `GOV-04`, `GOV-05`, `GOV-09`, `GOV-10`; `REPO-12`, `REPO-13` | |
| `R-EVD-*` (evidence, DoD, gates) | `05` | `REL-13`, `REL-14`, `REL-18`; `PERF-15` | gate file fields per `REL-13` |
| `R-PRF-*` (performance targets) | `03` | `PERF-01`…`PERF-16`; `PERF-P1`…`PERF-P7` | **Rev 4: numbers `C-04 OPEN`** — `PERF-02`; reconcile archived `[O]-10` (§7.2, §7.4) |
| `R-REL-*` (release, staged rollout) | `05` | `REL-11`, `REL-12`, `REL-15`, `REL-16`, `REL-P4` | rollout percentages/windows are owner decisions in the release plan (`05` §10) |
| `R-CHG-*` (change control) | `00` + `RULES.md` §8 | `RULES.md` §8; `GOV-02`, `GOV-04`, `GOV-07`; `REPO-14` | |

### 2.1 Canonical governance IDs (`01`) → appendix coverage

| Canonical ID | Rule (short) | Appendix coverage | Verdict |
|---|---|---|---|
| `GOV-01` | Program description: Performance First; Android + iOS; Global Grade; Staged Production; preserve existing product | implicit only | cite `GOV-01` |
| `GOV-02` | Decision carries ID, statement, state, owner, date, rationale, source | none | 01 governs |
| `GOV-03` | Owner decisions and recommendations in separate tables / ID ranges | none | 01 governs |
| `GOV-04` | Agent MUST NOT promote `PROPOSED` → `APPROVED` | partial | cite `GOV-04` |
| `GOV-05` | Report `BLOCKED: decision required — <ID>` instead of choosing | partial | canonical wording wins |
| `GOV-06` | Scope written before work: in / out / deferred | partial | cite `GOV-06` |
| `GOV-07` | Removing/altering approved behaviour cites the owner decision | partial | cite `GOV-07` |
| `GOV-08` | Every plan or PR states which rule 01–06 governs each change | `R-GIT-017` says BL-*/R-* — **differs** | MAP-C12 |
| `GOV-09` | Missing info → `[GAP]` + question; never a plausible value | partial | cite `GOV-09` |
| `GOV-10` | `OPEN` decision MUST NOT be used as resolved — blocked or behind a flag | partial | cite `GOV-10` |
| `GOV-P1`…`GOV-P5` | Prohibited: "obviously right" approval · merging ID schemes · writing an owner decision · continuing past `PENDING` · redefining program direction inside a technical document | none | 01 governs |

### 2.2 ID scheme (`01` §6) — prefixes that are canonical

| Prefix | Meaning |
|---|---|
| `D-xx` | owner identity decisions |
| `RD-xx` | prior recorded decisions |
| `C-xx` | conflicts — outcome only an owner decision or `PENDING`, no third outcome |
| `O-xx` | open questions (e.g. `O-6` gate names + thresholds) |
| `GOV-xx` | rule 01 IDs (also `GOV-Px`) |

`BL-*` (baseline) and `R-*` (appendix) are internal labels — never cite them as the rule that governs a change.

---

## 3. Canonical rules that change the baseline's meaning (highlight list)

| Canonical rule | What it forces | Where Rev 4 reflects it |
|---|---|---|
| `RULES.md` §3 (six-layer precedence) + `GOV-01` | `AGENTS.md` and the R2 guide are **technical guide proposals** (layer 5), not the top of the order | §2.1 rewritten; `BL-REPO-005` |
| `RULES.md` §4 / `00` decision states | every claim carries `APPROVED`/`PROPOSED`/`PENDING`/`OPEN`/`[GAP]`/`[H]`; aliases `[O]` `[Q]` `[P]` are display-only; more restrictive wins; `[O]` without decision ID = `PROPOSED` | §0.4.1 added; `BL-CHG-014`…`018` |
| `01` §3 + `00` Program Direction (`GOV-01`) | Android + iOS **both in scope**, Android ships first; iOS deferral is a recorded decision, never a default; sequencing: Rev 4 wrote `C-03 OPEN`; closed by `[O]-03` (§7.1) | §15.2 rewritten; `BL-REL-001`; `BL-INV-021` note |
| `02` §10 / `ARC-P6` | no stack chosen while `C-01` open (Rev 4 state); closed by `[O]-01` (§7.1) | §8.1 `PROPOSED` |
| `03` `PERF-02`, `PERF-04`, `PERF-15`, `PERF-P7` | budget values need an `APPROVED` decision (Rev 4: `C-04 OPEN`; archived `[O]-10` to reconcile — §7.2/§7.4); both platforms measured; no PASS without artifact; deferring iOS measurement prohibited | §13 `PROPOSED`; `BL-PERF-016` |
| `04` `SEC-01`, `SEC-02`, `SEC-03`, `SEC-12`, `SEC-13` | no device id as ownership proof; **no OTP/SMS auth path**; rotation + replay-family revoke; attestation risk decision; coarse location only | §14 note; `BL-GAP-020`; `BL-IDN-033` |
| `05` `REL-05`, `REL-13`, `REL-14` | both platforms tested on devices; gate file fields; `[GAP]` test case never invented | §12.1 note; evidence template fields |
| `06` `REPO-03`, `REPO-13`, `REPO-14` | prohibited commands; review-only default; archive never delete | §17 program change-control note |
| `05` §10 | rollout percentages / observation windows are owner decisions in the release plan | MAP-C16 |

### 3.1 Normative details worth quoting when drafting

- `REL-13` gate file **MUST** contain: candidate SHA · CI run link · migration version · automated evidence · manual device evidence · known issues · approvers. (Rev 3 template lacked `migration version` and `known issues` → fixed in Rev 4; MAP-C18.)
- `05` §6: gate file per gate = one markdown file, only links and command outputs; a row without a link is an open row; evidence register index links every gate file.
- `05` §9: identity tests **1–20 authoritative**; **21–35 `[GAP]`** — never invented (`REL-14`).
- `06` §9 source note: `NEXUS-BASELINE-v2.0` Rev A §13 repository state — the layer-3 document named in `RULES.md` §3 is not a current file; layer-3 slot declared **empty** by `RD-041` (`MAP-C08` / `BL-GAP-021` resolved).
- `02` §9: `NEXUS-BASELINE-v2.0` Rev A §10 `C-01` stack conflict `OPEN` (closed by `[O]-01`, §7.1).
- `04` §9: `NEXUS-BASELINE-v2.0` Rev A `C-06` attestation conflict `OPEN` (closed by `[O]-04`/`[O]-05`, §7.1).
- `03` §9: R2 numbered guide (NFR/SLO set) vs baseline Rev A §10 `C-04` — **conflicting numeric sets, therefore `PENDING`**.
- `00`: gate sequence Design → Build → Security → Performance → Release → Staged rollout — sequence **`APPROVED`**; gate names ratified by `RD-037`; numeric thresholds are the owner targets only (`[O]-10`/`RD-025`, `PERF-02`, `PERF-15`).
- `00` conflict matrix: 04 beats 03 (cache) · 03 beats 05 (test budget) · 06+01 beat 02 (rewrite vs protected files) · 01 beats 02 (no decision → `BLOCKED: decision required`) · two sources disagree → owner opens a conflict record.

---

## 4. Conflict register — appendix / Rev 3 vs canonical

*(C01–C13 carried from v1.1; C14–C18 new in v1.2. All are addressed in baseline Rev 4 unless stated.)*

### MAP-C01 — Precedence stack
Rev 3 §2.1 put `AGENTS.md` at rank 2. Canonical `RULES.md` §3 puts the program rules first and `AGENTS.md` in layer 5 (technical guide proposals); repository code is evidence only. → Rev 4 §2.1 replaced.

### MAP-C02 — State vocabulary
Rev 3 used `FROZEN` and `RV/IS/P/U/M/V` as if states. Canonical: `APPROVED`/`PROPOSED`/`PENDING`/`OPEN`/`[GAP]`/`[H]`; aliases display-only; `[O]` without decision ID = `PROPOSED`. → §0.4.1 added; `FROZEN` statuses replaced; S1 codes retained as measurement sub-column only.

### MAP-C03 — Performance targets, gate names, thresholds
Rev 3 "froze" nine numbers and `G0–G8` names. Canonical: numbers `C-04 OPEN` (`PERF-02`); gate names/thresholds `PENDING` (`C-04`, `O-6`); sequence `APPROVED`. → §13, §12.1, `BL-PERF-016`.

### MAP-C04 — Stack selection
Rev 3 §8.1 fixed stack. `C-01 OPEN`; `ARC-P6`. → §8.1 `PROPOSED`. (`C-01` closed by `[O]-01`, §7.1.)

### MAP-C05 — Platform direction and sequencing
Rev 3 `BL-REL-001` said Android-only. `00`/`01`: both in scope, Android ships first, deferral = recorded decision; sequencing `C-03 OPEN`. → §15.2, `BL-REL-001`, `BL-OOS-005`, `BL-GAP-008` rewritten; `BL-INV-021` flagged. (`C-03` closed by `[O]-03`, §7.1.)

### MAP-C06 — Identity model (owner corpus rank)
`AGENTS.md §1/§9` identity rules (no guest, one phone = one account) are layer 5; Identity v1.2/v1.3 is layer 4 and outranks them. Corpus is readable in-repo (`Baseline/IDENTITY-DESIGN-GUIDE-v1.2.md`, `Baseline/IDENTITY-TECH-SUMMARY.md`) → §4.1 must be re-derived with line references (§7.3); `BL-GAP-009` is an owner-ruling item, not a readability gap.

### MAP-C07 — Commit / PR citation
Existing commits (`793b804`, `ee6dc82`, `1381ac5`) carry no rule citation; `RULES.md` §7 requires `[<RULE-ID>] [<decision-or-state>]`; no history rewrite (06). → from now on cite canonical ID.

### MAP-C08 — "NEXUS baseline v2.0" has no current file
Precedence layer 3 names it; `Baseline/[H]/` holds v2.0 Rev A…Rev C.5, root `NEXUS-BASELINE-v2.0.md` deleted in `244d9a2`. → `BL-GAP-021`.

### MAP-C09 — Rule-set status vs appendix status
Program rules `APPROVED` (Owner-ratified 2026-12-15, KOMAW / Owner; rule text unchanged — §10); appendix non-normative; canonical edits need owner approval + version bump + changelog + `SHA256SUMS` in same commit (`RULES.md` §8).

### MAP-C10 — Deliberate omissions (`RULES.md` §9)
Numbers `C-04`, stack `C-01`, sequencing `C-03`, identity test cases 21–35 `[GAP]` — "the correct answer is the decision ID, not a number".

### MAP-C11 — Precedence text differs: `RULES.md` §3 (6 layers) vs `00` (5 layers)
File as program defect → `BL-GAP-022`; Rev 4 uses the six-layer form. Owner-stated precedence (record pending, §7.3) governs use of this map (§7).

### MAP-C12 — What a PR must cite (`GOV-08` vs `R-GIT-017`)
`GOV-08`: state which rule (01–06) governs each change. Appendix `R-GIT-017` (BL-*/R-*) is weaker. → `BL-REPO-002` updated; Appendix A checklist item added.

### MAP-C13 — Canonical ID families vs appendix `R-*`
`D-xx`, `RD-xx`, `C-xx`, `O-xx`, `GOV-xx`; rule IDs `<AREA>-nn`. `R-*`/`BL-*` internal only.

### MAP-C14 — `SEC-02` (no OTP/SMS) vs as-built email/OTP recovery
`04` `SEC-02`: removed auth channels MUST stay removed — no OTP or SMS authentication path, no typed-code fallback, removed endpoints return not-found (`SEC-P1`). Rev 3 §4.2 records `handleRecover` email OTP as **`RV` (7/7 tests)** and `BL-IDN-010` codifies "Recovery OTP: 6 digits, 10-min TTL…". → conflict `OPEN`; `BL-GAP-020`; `BL-IDN-033`; canonical `SEC-02` wins until the owner rules. **Resolved by `RD-028` (2026-12-15):** email-OTP recovery is excluded entirely with phone OTP/SMS; `SEC-02` stands.

### MAP-C15 — `SEC-12` attestation risk decision vs `D-023`
`SEC-12` requires attestation be an explicit recorded risk decision (signal vs gate, blast radius, failure behaviour; `SEC-P5` forbids a gate without it). Rev 3 §14.5 / §3.3 cite `D-023` GCP KMS + Play Integrity as ratified but no risk-decision record is in evidence. → confirm the record exists; file `[GAP]` if not. Not a settled conflict — an evidence gap.

### MAP-C16 — Rollout percentages vs "e.g. 5% → 25% → 100%, 24 h"
`05` §10: rollout percentages and observation windows are **owner decisions recorded in the release plan, not in the rule**. Rev 3 `BL-REL-004` quotes the Part 13 example. → read as an example only; state `PROPOSED`; the owner sets the plan.

### MAP-C17 — Two preflight formats (`00` vs `RULES.md` §5)
`00` fields: `program_direction_read · owning_rule_for_this_task · decision_state_of_each_claim · source_reference_for_each_claim · repository_authorization · branch_and_base_sha · stop_conditions_known`. `RULES.md` §5 fields: `rules_read · owning_rule · claims_and_states · source_reference_per_claim · repo_state · authorization · stop_conditions_known`. → emit the `RULES.md` §5 block (superset of intent: adds `rules_read`); both are on the same layer — note for the index.
REPORT block (`RULES.md` §5): `changed_files · committed · evidence · gates_touched · open_items`.

### MAP-C18 — Gate evidence template fields vs `REL-13`
Rev 3 §12.4/Appendix B template lacked `Migration version` and `Known issues` (and does not separate manual **device** evidence / approvers) required by `REL-13` / `05` §6. → Rev 4 added the two fields; gate files (`docs/production-guide/evidence/Gx.md`) follow the `REL-13` field list.

---

## 5. Rev 4 amendment record — all twenty applied (historical; see §7 for later state)

| # | Amendment | Rev 4 location | Status |
|---|---|---|---|
| 1 | Replace §2.1 precedence with `RULES.md` §3 six-layer stack | §2.1 | applied |
| 2 | Canonical state vocabulary + alias table; state every claim | §0.4.1 | applied |
| 3 | §13 + `BL-PERF-*` → `PROPOSED` (`C-04 OPEN`); `G0–G8` names → `PROPOSED` (`O-6`) | §13, §12.1 | applied |
| 4 | §8.1 stack → `PROPOSED` (`C-01 OPEN`) | §8.1 | applied |
| 5 | §15.2 platform → Android + iOS in scope; Android ships first; `C-03 OPEN` | §15.2, `BL-REL-001` | applied |
| 6 | §4 identity → `PROPOSED`; owner corpus (Identity v1.2/v1.3) outranks `AGENTS.md` | §4.1 note | applied |
| 7 | "NEXUS baseline v2.0" pointer — else `[GAP]` | §2.1, `BL-GAP-021` | applied (`[GAP]` recorded) |
| 8 | Commit/PR citation format — canonical ID + state | `BL-CHG-020` | applied |
| 9 | Baseline below the program rules | header "Authority", `BL-REPO-005` | applied |
| 10 | Replace every `FROZEN` status with `APPROVED` + ID or `PROPOSED` | header, §20.1 | applied |
| 11 | Governance pointer: `GOV-01`…`10` + `GOV-P1`…`P5` govern | §0.4.1, §14 note, `BL-CHG-015`… | applied |
| 12 | Checklist item → `GOV-08` wording | `BL-REPO-002`, Appendix A | applied |
| 13 | 00 conflict-resolution matrix referenced | §2.1 bullets | applied (pointer) |
| 14 | 01 §7 verification evidence | §20.1 states | applied |
| 15 | Canonical ID families; `BL-*` internal only | §0.4.1, `BL-CHG-014` | applied |
| 16 | `ARC-P6` — no stack while `C-01` open | §8.1 note | applied |
| 17 | `REL-13` gate-file fields in evidence template | §12.4, App. B | applied |
| 18 | `PERF-04` / `PERF-P7` — both platforms measured | `BL-PERF-016`, §15.2 | applied |
| 19 | `SEC-02` / `SEC-12` / `SEC-13` pointers | §14 note, `BL-IDN-033`, `BL-GAP-020` | applied |
| 20 | Open decisions register gains `C-01`, `C-03`, `C-04`, `O-6` | §19.2 | applied |

---

## 6. Next (historical — v1.4 list; current status in §8)

> **v1.5:** items 1–2 are recorded in `rules/OWNER-DECISIONS.md` (`RD-025`…`RD-029`); the §4–§7 re-derivation is `rules/REV5-RE-DERIVATION-DRAFT.md` (committed `a56e1fd`); remaining open items are in `OWNER-DECISIONS.md` §2. **v1.7:** the remaining rulings (`RD-030`…`RD-043`) are recorded in the same register; the "still open" wording of item 1 is superseded by §10. The v1.4 text below is kept as history.

1. Owner record: (a) OTP/SMS ruling → owner-dated record + free ID (`[O]-12`+ or `RD-`), stating whether email-OTP recovery is covered (phone OTP/SMS removal is already corpus-grounded — §7.2); (b) Owner-stated precedence → record ID/date; (c) reconcile archived `[O]-08`…`[O]-11` with `O-12`/`O-5`, `O-9`, `C-04`/`O-14`, `O-13`; still open: App Attest provider `[Q]`, `O-6`, `O-15`, `D-09`/`D-11`, `O-4`, `RD-021`, F-1 design (`D-1…D-3`), layer-3 file (`BL-GAP-021`).
2. Program defect: fix the `00` vs `RULES.md` §3 precedence text (`BL-GAP-022`) and the preflight-block difference (`MAP-C17`) in the index first.
3. Baseline: re-derive §4–§7 from the tracked owner corpus with line references and apply `[O]-01`…`[O]-11`/`RD-021` in the next corrected revision (Rev 5); the tracked root Rev 4 stays `PROPOSED` until then (§7.3).
4. Appendix: archive `rules/NEXUS-RULES-v1.0.md` as `[H]` (recommended in `rules/APPENDIX-REMEDIATION.md`) or regenerate after the baseline correction; until then it stays non-normative.

---

## 7. v1.4 — corrections to the withdrawn v1.3 addendum

> The v1.3 addendum is **withdrawn** (wrong `[O]` mapping; `[O]-08` collision; corpus/repo readability claims; Rev 4 ↔ Rev 5 ambiguity). This section replaces it.

### 7.1 Owner decisions per `NEXUS-BASELINE-v2.0.md` §1A @ `150b52a` (tag `v2.0-revB-partial`)

| ID | Decision | Effect |
|---|---|---|
| `[O]-01` | Stack — Go + GraphQL BFF + Flutter Web dashboard + GCP KMS | `C-01` closed |
| `[O]-02` | Location — personal profile township-only; precise coordinates not stored | confirms INV-08 / D-006 |
| `[O]-03` | Platform — Android + iOS, Global; Android ships first | `C-03` closed |
| `[O]-04` | Attestation — risk signal; **only the automatic account-creation hard gate is removed**; GCP KMS + Play Integrity continue | `C-06` closed; App Attest provider `[Q]` |
| `[O]-05` | **RD-023 hard-gate clause superseded** | `C-06` wording |
| `[O]-06` | **ID namespace — `RD-` prefix** | decision-ID scheme |
| `[O]-07` | **RD-021 store payments — `OPEN` continues** (blocks G8 + store builds) | `RD-021` open |

### 7.2 Archived owner decisions that v1.3 missed — `[O]-08`…`[O]-11` are taken

| ID | Decision | Source |
|---|---|---|
| `[O]-08` | **Nearby Discovery (`O-12`, `C-02`)** | `Baseline/[H]/NEXUS-BASELINE-v2.0-RevC.1.md:74`; `RevC.2.md:72` |
| `[O]-09` | Session policy — 15 m / 30 d / 90 d absolute | `Baseline/[H]/NEXUS-BASELINE-v2.0-RevC.2.md:73–75` |
| `[O]-10` | NFR + RTO/RPO | same |
| `[O]-11` | Host region — Singapore | same |

**OTP/SMS ruling — resolved by `RD-028` (2026-12-15).** Phone OTP/SMS removal is grounded in the tracked owner corpus — `Baseline/IDENTITY-DESIGN-GUIDE-v1.2.md` lines 3, 65–78 (remove all Phone OTP/SMS providers; delete `/auth/otp/*`, replace with `/auth/google`, `/auth/apple`, `/auth/guest`). Email-OTP recovery is also **excluded entirely (REMOVED)** under `RD-028` (`rules/OWNER-DECISIONS.md`); `[O]-08` remains Nearby Discovery. (This paragraph's earlier `OPEN-RECORD` state is superseded — §8.)

### 7.3 Facts corrected (v1.3 errors)

- **Corpus is readable** — `Baseline/IDENTITY-DESIGN-GUIDE-v1.2.md`, `Baseline/IDENTITY-TECH-SUMMARY.md` are tracked in the repo. `BL-GAP-009` is **not** "verbatim `[GAP]`"; baseline §4 must be re-derived with line references.
- **Repository is readable** (owner working tree / SSH). `BL-GAP-014` ("repo unreadable") is a sandbox-session limitation only, not a repo fact.
- **Rev 4 vs Rev 5** — root `NEXUS-BASELINE-v1.0.md` is **Rev 4** (`2eff379d…`, tracked, `PROPOSED` — not ratified; its §4/§8.1/§15.2 still reflect the pre-`[O]` state — identity from `AGENTS.md`, `C-01`/`C-03` marked `OPEN`). The Rev 5 draft (`fc013ded…`, formerly untracked `rules/NEXUS-BASELINE-v1.0.md`) is **not adopted**; it was archived unadopted as `[H]` to `Baseline/[H]/NEXUS-BASELINE-v1.0-Rev5-DRAFT-unadopted.md` (commit `d46365f`, `REPO-14`; owner instruction 2026-12-15, bytes unchanged). It uses the wrong `[O]` mapping and the non-existent `[O]-08` — do not cite. Rev 4 stays the tracked baseline of record only until a corrected Rev 5 is issued.
- **Owner-stated precedence** (Owner decision > Owner corpus > program rules 00–06 > R2 proposals > code) — **confirmed by `RD-026` (2026-12-15)**; text now in `RULES.md` §3 and `00`; former `NEXUS baseline v2.0` layer removed (`RD-041`); `BL-GAP-022` precedence part closed; preflight-block difference (`MAP-C17`) closed by `RD-042`; all eight rule files `APPROVED` (Owner-ratified 2026-12-15) — §10. (`rules/OWNER-DECISIONS.md`)

### 7.4 Open list after reconcile (v1.4 snapshot — current list in §8 and `rules/OWNER-DECISIONS.md` §2)

- Read first (archived owner decisions): `[O]-08` Nearby · `[O]-09` session · `[O]-10` NFR + RTO/RPO · `[O]-11` host region Singapore → reconcile `O-12`/`O-5`, `O-9`, `C-04`/`O-14` against them before listing anything open.
- Still requiring owner input: email-OTP recovery ruling → dated record + free ID (phone OTP/SMS is corpus-grounded); refresh TTL `O-13` (reconcile archived `[O]-09`); App Attest provider `[Q]`; gate names/thresholds `O-6`; `O-15`; `D-09`/`D-11`; `O-4`; `RD-021`; `D-1…D-3` (F-1 design); layer-3 file (`BL-GAP-021`); `00` vs `RULES.md` §3 precedence text (`BL-GAP-022`).

---

## 8. v1.5 — state alignment after `rules/OWNER-DECISIONS.md` (2026-12-15)

**Register:** `rules/OWNER-DECISIONS.md` is the non-archived owner decisions register (`a0701bd`); archived `Baseline/[H]/` files remain `[H]` (provenance only, `REPO-14`).

| Decision | Effect on this map |
|---|---|
| `RD-025` | Confirms and copies forward `[O]-01`…`[O]-11` from archived RevC.2 §1A; the "confirmation pending" wording in §A2/§7 is superseded. |
| `RD-026` | Precedence confirmed as the owner-stated five layers; `00` (v0.3) and `RULES.md` §3 (v0.4) fixed; `NEXUS baseline v2.0` layer removed; `BL-GAP-022` precedence part closed. The six-layer and "record pending" text in earlier sections is historical. |
| `RD-027` | Rev 4 §6 ledger / points / vouchers / boosts / business posts / marketplace held — excluded from v1; not carried into corrected Rev 5; Premium (corpus) unaffected. |
| `RD-028` | Email-OTP recovery excluded entirely (REMOVED) with phone OTP/SMS; `OPEN-RECORD` closed; `SEC-02` stands. |
| `RD-029` | O-5 jitter period = 1 week; band count 5 + jitter 200–500 m per `LOCATION-NEARBY.md:76–78`; remaining Location §8 items (`:230`, `:232`, `:234`, `:235`, `:236`) stay `PENDING` — superseded: resolved by `RD-031`…`RD-035` (§10). |

**Stale pointers fixed in the v1.5 commit:** `RULES.md` §9 (`C-01`/`C-03`/`C-04` → `[O]-01`/`[O]-03`/`[O]-10`, plus `RD-027`); `00` gate line (`C-04` → `[O]-10`; gate names stay `PENDING` `O-6`); `02` §9 (`C-01` closed `[O]-01`); `03` §9 (`C-04` resolved `[O]-10`, targets only); `04` §9 (`C-06` closed `[O]-04`/`[O]-05`, App Attest `PENDING`); `rules/README.md` precedence; `rules/REV5-RE-DERIVATION-DRAFT.md` post-register update; `rules/APPENDIX-REMEDIATION.md` register/status.

**Still open (authoritative list: `rules/OWNER-DECISIONS.md` §2):** *superseded by §10 — kept as the v1.5 snapshot.* App Attest provider `PENDING` (`O-16`); gate names `PENDING` (`O-6`, rules 00); store payments `OPEN` (`RD-021`/`[O]-07`); T-21…T-35 `[GAP]`; "max 10 sessions" `PROPOSED`/`[P]`; Location §8 residuals; Legal/Product items (`O-1`…`O-4`, `O-10`, `O-11`, `O-17`/`LEG-*`, D-09/D-11/D-12); Consolidated §9 `O-*`; F-1 design `D-1…D-3`; `MAP-C17` preflight-block difference; Location doc `:139` `phone(hash)` annotation request (A5 #1); `BL-GAP-021` layer-3 declaration.

---

## 9. v1.6 — §2 open-items review (2026-12-15)

**Register:** `rules/OWNER-DECISIONS.md` rows `RD-030`…`RD-042` (all `APPROVED`, KOMAW / Owner, 2026-12-15).

| Decision | Effect on this map / rules |
|---|---|
| `RD-030` | App Attest approved as iOS attestation provider alongside Play Integrity (Android), risk-signal policy `[O]-04` only; `O-16` resolved; `04` v0.3 §9 updated. |
| `RD-031`…`RD-035` | Location §8 residuals resolved: geohash Phase 1 only (`RD-031`), background location with explicit consent (`RD-032`; corpus recommendation at `:232` overridden by owner), no fixed P2P throughput claim (`RD-033`), on-device transfer history (`RD-034`), Radar Profile-only never Discover (`RD-035`). |
| `RD-036` | Max 10 active sessions per user approved (`LOCATION-NEARBY.md:140`). |
| `RD-037` | Six gate names ratified (`00` line 109); `O-6` (rules 00) closed; `00` v0.4 gate line updated. |
| `RD-038` | O-1 Premium restore/transfer follows corpus flow (`IDENTITY-TECH-SUMMARY.md:417–439`). |
| `RD-039` | O-3 / `D-12`: cooldown device-only. |
| `RD-040` | O-10: Android GA first, then iOS; `RULES.md` v0.5 §9 updated. |
| `RD-041` | `BL-GAP-021`: layer-3 slot declared empty; `RULES.md` v0.5 §3 updated. |
| `RD-042` | `MAP-C17` closed: `00` preflight block aligned to `RULES.md` §5 (`00` v0.4). |

**Still open (authoritative list: `rules/OWNER-DECISIONS.md` §2):** *superseded by §10 — kept as the v1.6 snapshot.* `O-11` `applicationId` (`PENDING` — owner confirmed keep pending 2026-12-15; `APK-02` holds); store payments `RD-021`/`[O]-07` `OPEN`; tests T-21…T-35 `[GAP]`; Legal `O-2`/`O-4` (`D-09`/`D-11`)/`O-17` `PENDING`; Consolidated §9 `O-3`/`O-5`…`O-11` `PENDING`; F-1 design `D-1…D-3` `OPEN`; Location doc `:139` `phone(hash)` annotation request (A5 #1); appendix archive `[H]` / regenerate; corrected Rev 5.

---

## 10. v1.7 — ratification and `RD-043` (current controlling state, 2026-12-15)

**Rule set:** all eight canonical files (`RULES.md` + `00`–`06`) are **`APPROVED`** — Owner-ratified 2026-12-15 by KOMAW / Owner; metadata only (status, Owner, ratification date), rule text unchanged; `rules/SHA256SUMS` regenerated and verified 8/8 OK. The derived map itself stays `PROPOSED` (non-canonical).

**New register decision:**

| Decision | Effect on this map / docs |
|---|---|
| `RD-043` | Owner approves the retention/deletion periods in `docs/NEXUS-RETENTION-MATRIX.md` v2 — personal-data purge within T0 + 30 days, backup purge ≤ T0 + 35 days, `FIN-01` 5-year financial-record preservation, `LEG-06` legal-hold suspension, no 3-year retention tier. Resolves the matrix/register conflict (`O-2`/`O-4` purge/evidence periods row in `OWNER-DECISIONS.md` §2). The legacy label `[O]-15` in the matrix/roadmap/protocol was not in the register and is replaced by `RD-043`. **Caveats:** 3-year tier must not be built pending written legal opinion (`O-17`/`LEG-01`–`LEG-03` remain `PENDING` counsel); `08-SECURITY-PRIVACY.md` is not tracked in this repo, so its quoted `FIN-01`/`LEG-06` text is carried as recorded pending source verification. |

**Still open (authoritative list: `rules/OWNER-DECISIONS.md` §2):** `O-11` `applicationId` `PENDING` (owner confirmed keep pending); store payments `RD-021`/`[O]-07` `OPEN`; tests T-21…T-35 `[GAP]`; Legal `O-17`/`LEG-01`–`LEG-03` `PENDING` counsel; Consolidated §9 `O-*` `PENDING`; F-1 design `D-1…D-3` `OPEN`; Location doc `:139` `phone(hash)` annotation request (A5 #1); appendix archive `[H]` / regenerate; corrected Rev 5.

**Closed since v1.6:** `RD-030` App Attest · `RD-031`…`RD-035` Location §8 residuals · `RD-036` max 10 sessions · `RD-037` gate names (`O-6` rules 00) · `RD-038` O-1 Premium restore · `RD-039` O-3/`D-12` cooldown device-only · `RD-040` O-10 iOS sequencing · `RD-041` `BL-GAP-021` layer-3 empty · `RD-042` `MAP-C17` preflight · `RD-043` retention matrix (`O-2`/`O-4` periods).
