# NEXUS — Rules Entry Point

**Read this file first, every session. Then read the rule files in the order given below.**

| Field | Value |
|---|---|
| Program | NEXUS Global Production Engineering Program |
| Direction | Performance First · Android + iOS · Global Grade · Staged Production |
| Rule set version | `0.5` |
| Status | `APPROVED` — Owner-ratified 2026-12-15; in force for every session |
| Owner | KOMAW / Owner |
| Ratified on | 2026-12-15 |
| Files | 8 (`RULES.md` + `00`…`06`) |
| Integrity | `SHA256SUMS` in this directory |

---

## 1. Reading order (and why)

Read in this order **once per session**. Do not read only the file that seems relevant — the rules reference each other, and a decision made under one rule is validated by another.

| # | File | Read it because | Depth |
|---|---|---|---|
| 1 | `00-program-index.md` | It is the spine: precedence, decision states, conflict matrix, preflight, stop conditions. Everything else assumes it. | full |
| 2 | `01-project-governance.md` | Decides what may be built at all. Without it you cannot tell `APPROVED` from `PROPOSED`. | full |
| 3 | `02-architecture.md` | Fixes the structure you are allowed to change, and requires preservation of the existing product. | full |
| 4 | `03-performance-engineering.md` | Highest engineering priority. Sets the measurement obligation before any code. | full |
| 5 | `04-security-privacy.md` | **Can veto 02 and 03.** Read after them so you know what it is constraining. | full |
| 6 | `05-testing-release.md` | Defines the evidence that proves the work and the staged path to users. | full |
| 7 | `06-repository-protection.md` | **Can veto every action.** Read last so it governs how you execute everything above. | full |

**Why not alphabetical or by importance:** the order is the execution order. Governance authorizes → architecture shapes → performance constrains the shape → security constrains both → testing proves it → repository protection governs the act of changing anything. A rule read out of order produces work that must be redone.

---

## 2. Trigger map — which rule owns the task

| If the task is about… | Owning rule | Consulted rules |
|---|---|---|
| scope, priority, "should we build this", a conflict between documents | `01` | `00` |
| screens, modules, services, contracts, data flow, stack | `02` | `01`, `04` |
| speed, jank, startup, latency, memory, battery, bundle size | `03` | `02`, `05` |
| auth, sessions, tokens, keys, PII, location, money, admin access | `04` | `05` |
| tests, CI, gates, rollout, rollback, incident | `05` | `03`, `04` |
| files, git, branches, commits, migrations, secrets, production config | `06` | `01` |
| anything at all, before the first write | `00` preflight | — |

---

## 3. Precedence

```
Owner written decision
  > owner source corpus (Identity v1.2/v1.3, Building Documents, Location, Abuse/Offline, UX ratification)
    > this program (RULES.md + 00–06, APPROVED)
      > technical guide proposals (R2 numbered guide, blueprints, prototype)
        > repository code (evidence only)
```

- Owner-stated five-layer order, confirmed by `RD-026` (`rules/OWNER-DECISIONS.md`, 2026-12-15). The former `NEXUS baseline v2.0` layer is removed from precedence — no live layer-3 file exists; the layer-3 slot is declared empty (`BL-GAP-021`, `RD-041`).
- A lower layer **MUST NOT** override a higher one.
- Repository code is *evidence of what exists*, never *authority for what should be*.
- Where two documents in the same layer disagree, the item is `OPEN` until the owner decides. Do not average, do not pick the newer.

---

## 4. Every claim carries a state

**Canonical vocabulary:** `APPROVED` · `PROPOSED` · `PENDING` · `OPEN` · `[GAP]` · `[H]`

A sentence without a state is a defect. A missing value is `[GAP]` plus a question — **never** a plausible number.

### 4.1 Document aliases (recognized, lowest privilege)

The baseline and owner documents use short markers. They are accepted as **display aliases** and never override the canonical set:

| Alias | Expands to | Meaning | May an agent act? |
|---|---|---|---|
| `[O]` | `APPROVED` | Owner-recorded decision | Yes |
| `[Q]` | `PENDING` / `OPEN` | Question awaiting an answer | No |
| `[P]` | `PROPOSED` | Engineer's proposal | No |
| `[H]` | `[H]` | Historical | No |
| `[GAP]` | `[GAP]` | Source does not exist | No |

**Conflict rule:** if an alias and the canonical state disagree in the same sentence, the **more restrictive** one wins — `[Q]` beats `[O]`, and `[GAP]` beats everything. An item marked `[O]` without a named owner decision ID is treated as `PROPOSED`.

---

## 5. Session protocol

**Before the first write**, emit:

```
PREFLIGHT
  rules_read                       : 00,01,02,03,04,05,06
  owning_rule                      : <id>
  claims_and_states                : <list>
  source_reference_per_claim       : <list>
  repo_state                       : branch / HEAD / untracked
  authorization                    : review-only | implementation (owner, date, scope)
  stop_conditions_known            : yes
```

**After the work**, emit:

```
REPORT
  changed_files                    : <exact list, verified against git status>
  committed                        : yes/no (never guess)
  evidence                         : <links or command outputs>
  gates_touched                    : <ids>
  open_items                       : <ids or none>
```

---

## 6. Stop conditions (from `00` §Universal stop conditions)

Stop and report `BLOCKED: <condition>` when: a source is unavailable · a decision is `PENDING`/`OPEN` and the work depends on it · a value would have to be invented · a secret would enter the repo/log/chat · history would need rewriting · an applied migration would be edited or an unverified migration run on production · authorization would be exceeded · a test or measurement would be reported as PASS without evidence.

**Nothing else is a valid reason to stop.** A missing style guide, an unclear ticket, or an aesthetic preference are not stop conditions — choose a defensible default, state it, proceed.

---

## 7. Citing rules in commits and PRs

Format: `<type>(<area>): <what> [<RULE-ID>] [<decision-or-state>]`

```
feat(feed): lazy carousel preload window [PERF-12] [APPROVED]
docs(rules): add rules 00-06 [GOV-08] [PROPOSED]
fix(auth): reject binding-less sign-in [SEC-01] [BLOCKED: D-xx pending]
```

A commit that cites no rule is rejected by review.

---

## 8. Change control

- Any change to a `MUST` / `MUST NOT` line: owner approval + version bump + changelog entry.
- A change to `SHA256SUMS` in the same commit as the files it covers.
- Rules are never edited to match an implementation. The implementation changes, or the owner amends the rule.
- Superseded rule files are archived, never deleted.
- Changelog: `0.1` initial set · `0.2` added §4.1 document aliases (`[O]`, `[Q]`, `[P]`) after the baseline was found to use them alongside the canonical state set · `0.3` §3 precedence rewritten to the owner-stated five-layer order — owner corpus above the program rules, `NEXUS baseline v2.0` layer removed (`RD-026`, 2026-12-15; `BL-GAP-022`) · `0.4` §9 stale decision pointers updated to `[O]-01`, `[O]-03`, `[O]-10` and `RD-027` (`rules/OWNER-DECISIONS.md`, 2026-12-15) · `0.5` §3 layer-3 slot declared empty (`RD-041`); §9 platform sequencing set to Android GA first, then iOS (`RD-040`) · ratification — Owner-ratified 2026-12-15 (KOMAW / Owner); rule text unchanged from 0.5.

---

## 9. What this rule set deliberately does not contain

- Numeric performance targets — owned by owner decision `[O]-10` (archived `RevC.2` §10A; copied forward in `rules/OWNER-DECISIONS.md`); targets are not measurements (`PERF-15`; `PERF-02`), and inventing numbers is prohibited.
- Stack selection — closed by `[O]-01` (Go + GraphQL BFF + Flutter Web dashboard + GCP KMS; `rules/OWNER-DECISIONS.md`).
- Platform sequencing details — platform scope closed by `[O]-03` (Android + iOS, Global; Android ships first); sequencing decided by `RD-040` — **Android GA first, then iOS** (`rules/OWNER-DECISIONS.md`, 2026-12-15).
- Test contents for identity cases 21–35 — `[GAP]` in the source; must not be written here.
- Ledger, points, vouchers, boosts, business posts and marketplace — held out of v1 by `RD-027` (`rules/OWNER-DECISIONS.md`); not part of this rule set.

If you are asked for any of the above, the correct answer is the decision ID, not a number.
