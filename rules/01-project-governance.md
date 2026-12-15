# 01 — Project Governance

**Rule ID:** `GOV` · **Version:** 0.1 · **Status:** `APPROVED` · **Owner:** KOMAW / Owner · **Ratified on:** 2026-12-15 · **Accountable roles:** product owner

---

## 1. Purpose

Define how NEXUS decides, records and executes — so that every later engineering action has an unambiguous authority, an explicit state, and a traceable origin. This rule exists to prevent the single most expensive failure in this program: work built on a decision that was never made.

## 2. Scope

Applies to product scope, decision records, platform direction, quality direction, release strategy, and the boundary between recommendation and authorization. Applies to humans, agents and CI alike. Does not define architecture, performance numbers, security controls, test evidence or repository mechanics — those belong to rules 02–06.

## 3. Program Alignment

| Program item | How this rule serves it |
|---|---|
| Performance First | Performance work is authorized only when its target is `APPROVED`; untargeted optimization is prohibited |
| Android + iOS | Both platforms are in scope at decision level; deferral of iOS is a recorded decision, never a default |
| Global Grade | "Global Grade" is defined by evidence requirements, not by adjectives |
| Staged Production | Every stage transition is an owner-visible decision, not an engineer's judgment |
| Feature preservation | Any change that removes an approved product behavior requires an explicit owner decision |

## 4. Core Principles

1. **Decision before execution.** No implementation of an undecided item.
2. **One register.** Decisions live in one place, with one ID scheme, one state, one owner.
3. **Recommendation is not decision.** A technical recommendation carries no authority until ratified.
4. **State is visible.** Every claim is labeled `APPROVED` / `PROPOSED` / `PENDING` / `OPEN` / `[GAP]` / `[H]`.
5. **Silence is not approval.** Absence of objection is `PENDING`.
6. **Reversal is written.** A ratified decision changes only by a written reversal with the same rigor.
7. **Scope is a contract.** Out-of-scope work is a defect even when it is good work.

## 5. Mandatory Rules

| ID | Rule |
|---|---|
| `GOV-01` | The program **MUST** be described as: Performance First; Android + iOS; Global Grade; Staged Production; preserve existing product design and functionality. |
| `GOV-02` | Every decision **MUST** carry: ID, statement, state, owner, date, rationale, and the source that proves it. |
| `GOV-03` | Owner decisions and technical recommendations **MUST** be stored in separate tables and **MUST NOT** share an ID range. |
| `GOV-04` | An agent **MUST NOT** promote a `PROPOSED` item to `APPROVED`. |
| `GOV-05` | An agent **MUST** report `BLOCKED: decision required — <ID>` rather than choose between two conflicting authorities. |
| `GOV-06` | Scope **MUST** be written before work starts: in-scope, out-of-scope, and explicitly deferred. |
| `GOV-07` | A change that removes or alters approved product behavior **MUST** cite the owner decision that authorizes it. |
| `GOV-08` | Every plan or PR **MUST** state which rule (01–06) governs each of its changes. |
| `GOV-09` | Missing information **MUST** be recorded as `[GAP]` with a question; it **MUST NOT** be filled with a plausible value. |
| `GOV-10` | A decision marked `OPEN` **MUST NOT** be used as if resolved; dependent work is blocked or built behind a flag. |

## 6. Implementation Guidance

- Keep three artifacts: **decision register**, **open-question register**, **scope statement**. Nothing else is authoritative.
- Use prefixed IDs: `D-xx` (owner identity decisions), `RD-xx` (prior recorded decisions), `C-xx` (conflicts), `O-xx` (open questions), `GOV-xx` (this rule).
- A conflict record has exactly two possible outcomes: an owner decision, or `PENDING`. There is no third outcome.
- When two source documents disagree, quote both lines and file the conflict. Do not average them, do not pick the newer one silently.
- Re-state the decision state in the change note, not only in the register — reviewers read the change note.

## 7. Verification Requirements

| Evidence | Form |
|---|---|
| Decision register present and current | file link + last-changed date |
| Every claim in a plan carries a state | line-by-line review sheet |
| Scope statement exists per work item | short block: in / out / deferred |
| Conflicts have an outcome or `PENDING` | conflict table |
| No `PROPOSED` item implemented without a flag | diff review |

## 8. Prohibited Actions

| ID | Prohibited |
|---|---|
| `GOV-P1` | Declaring an item approved because it is "obviously right" |
| `GOV-P2` | Merging two decision registers with different ID schemes |
| `GOV-P3` | Writing a decision that the owner did not write or ratify |
| `GOV-P4` | Continuing past a `PENDING` decision "for now" |
| `GOV-P5` | Redefining program direction (platforms, quality target, release strategy) inside a technical document |

## 9. Source References

Policies and scope statements in the owner corpus: Building Documents v1.0 (`D-01…D-16`), Identity v1.2, Identity Detailed Technical Summary. Program-level direction as stated by the owner for this program (Performance First; Android + iOS; Global Grade; Staged Production).

## 10. Approval & Change Control

Any change to a `MUST` line requires owner approval and a version bump. The decision register is never edited to match an implementation; implementations change to match it.
