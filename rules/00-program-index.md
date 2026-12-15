# 00 — NEXUS Global Production Engineering Program (Index)

**Document class:** Governance spine — binds rules 01–06 into one system.
**Status:** `APPROVED` — Owner-ratified 2026-12-15 (§10 of each rule).
**Applies to:** every human, agent, or CI job that touches NEXUS.
**Precedence:** Owner written decision > owner source corpus > this program (`RULES.md` + `00`–`06`, `APPROVED`) > R2 technical proposals > repository code (evidence only). Confirmed by `RD-026` (`rules/OWNER-DECISIONS.md`, 2026-12-15).

---

## Program Direction

| Item | Value |
|---|---|
| Program | NEXUS Global Production Engineering Program |
| Direction | **Performance First** |
| Platforms | **Android + iOS** (both in scope; Android ships first) |
| Quality target | **Global Grade** |
| Release strategy | **Staged Production** |
| Primary objective | A fast, smooth, reliable, secure and commercially scalable NEXUS platform **without sacrificing the existing product design and functionality** |

---

## How the six rules connect

The rules are not a checklist of six separate files. They form one pipeline. Each stage has one owning rule, and every stage outputs evidence that the next stage requires.

```
        ┌──────────────────────────────────────────────────┐
        │ 01 PROJECT GOVERNANCE — decides and records      │
        │   owner decisions · states · scope · stop rules  │
        └───────────────┬──────────────────────────────────┘
                        │ approved scope + decision IDs
        ┌───────────────▼──────────────────────────────────┐
        │ 02 ARCHITECTURE — preserves what exists          │
        │   prototype→native · layering · data flow        │
        └───────────────┬──────────────────────────────────┘
                        │ architecture baseline + ADRs
        ┌───────────────▼──────────────────────────────────┐
        │ 03 PERFORMANCE — the highest engineering priority│
        │   startup · 60 FPS · latency · memory · battery  │
        └───────────────┬──────────────────────────────────┘
                        │ measured budgets (both platforms)
        ┌───────────────▼──────────────────────────────────┐
        │ 04 SECURITY & PRIVACY — constrains 02/03/05      │
        │   auth · data · keys · location · ledger         │
        └───────────────┬──────────────────────────────────┘
                        │ threat controls + evidence
        ┌───────────────▼──────────────────────────────────┐
        │ 05 TESTING & RELEASE — proves it                 │
        │   unit · integration · E2E · perf · security     │
        └───────────────┬──────────────────────────────────┘
                        │ gate evidence → staged rollout
        ┌───────────────▼──────────────────────────────────┐
        │ 06 REPOSITORY PROTECTION — protects it all       │
        │   history · files · secrets · authorization      │
        └──────────────────────────────────────────────────┘
```

**Reading direction:** 01 decides → 02 and 03 build → 04 constrains → 05 proves → 06 protects. Rule 04 may veto any output of 02/03; rule 06 may veto any action from 01–05 that is not authorized.

---

## Rule map

| File | Owns | Gates it closes | Evidence it produces |
|---|---|---|---|
| `01-project-governance.md` | scope, decision states, authority | all | decision register, scope statement |
| `02-architecture.md` | structure, layering, preservation | design | ADRs, module map, data-flow map |
| `03-performance-engineering.md` | latency, frame rate, resources | perf | profiler traces, benchmark tables |
| `04-security-privacy.md` | auth, data, keys, location, money | security | threat model, test results, key inventory |
| `05-testing-release.md` | proof and rollout | release | CI runs, gate files, rollout log |
| `06-repository-protection.md` | history, files, secrets, approval | every action | commit trail, approval records |

---

## Decision states (used by every rule)

Every statement in this program carries exactly one state. No statement may be presented without one.

| State | Meaning | May an agent act on it? |
|---|---|---|
| `APPROVED` | Owner ratified, in writing | Yes |
| `PROPOSED` | Written recommendation, not ratified | **No** — implement only behind a flag or not at all |
| `PENDING` | Owner asked to decide; decision not received | No |
| `OPEN` | Two sources disagree; a decision record exists | No |
| `[GAP]` | Source does not exist | **No — never invent** |
| `[H]` | Historical / superseded | No — reference only |

**Rule of no invention:** if a value is missing, the correct output is `[GAP]` plus a question, never a plausible number.

---

## Enforcement levels

| Level | Keyword | Breach consequence |
|---|---|---|
| Mandatory | **MUST** | Change rejected |
| Mandatory negative | **MUST NOT** | Change rejected |
| Recommended | SHOULD | Must be justified in the PR/change note |
| Optional | MAY | None |

A rule breach is not a style comment. It is a defect with the same weight as a failing test.

---

## Gate sequence (rule 05)

```
Design gate → Build gate → Security gate → Performance gate → Release gate → Staged rollout
```

Gate names are ratified — Design gate → Build gate → Security gate → Performance gate → Release gate → Staged rollout (`RD-037`, `rules/OWNER-DECISIONS.md`). Numeric performance and reliability targets are owner decision `[O]-10` (`rules/OWNER-DECISIONS.md`; targets only, never measurements without an artifact — `PERF-15`). The sequence itself is **`APPROVED`** (Staged Production direction).

A gate closes only on evidence that is (a) produced by a command or device run, (b) reproducible, and (c) linked from the gate file. An unmeasurable target **MUST NOT** be marked PASS.

---

## Conflict resolution between rules

| Situation | Winner | Action |
|---|---|---|
| 03 wants a cache that 04 forbids | **04** | Redesign; never weaken 04 |
| 05 has no budget to test a 03 target | **03** | Target stays; test must be built |
| 02 wants a rewrite, 06 forbids touching files | **06 + 01** | Stop; request authorization |
| 01 has no decision, 02 needs one | **01** | Stop at `BLOCKED: decision required` |
| Two source documents disagree | Owner | Open a conflict record; do not pick silently |

---

## Preflight — every session, every agent

Before the first write, produce this block. If any line is not "yes", stop.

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

(The preflight block is aligned to `RULES.md` §5 — `RD-042`, 2026-12-15; `MAP-C17` closed.)

---

## Universal stop conditions

An agent **MUST** stop and report — never improvise — when:

1. A needed source document is unavailable or unreadable.
2. A decision is `PENDING`/`OPEN` and the task depends on it.
3. A value would have to be invented.
4. A secret would enter the repository, a log, or a chat.
5. History would need rewriting (reset, force-push, rebase of published commits).
6. A migration would be edited after being applied, or run against production.
7. Authorization scope would be exceeded (review-only → implementation).
8. A test or measurement would be reported as PASS without evidence.

The report format is fixed: `BLOCKED: <condition>` + what is needed + what was not done.

---

## Change control for this program

- Every rule file carries a version, a status, and a change log.
- A change to any `MUST` line requires owner approval and a version bump.
- Rules 01–06 **MUST NOT** contradict each other; a contradiction is filed as a program defect and fixed in the index first, then in the rule files.
- Rule text is never edited to match an implementation. The implementation changes, or the owner amends the rule.

---

## Source references

Owner corpus (authoritative): Identity v1.2; Identity Detailed Technical Summary (v1.2 + v1.3); Building Documents v1.0; Location / Nearby; Abuse Logging & Offline-First; ဆုံးဖြတ်ချက် အတည်ပြုချက်.
Program corpus (`[H]` where conflicting): `NEXUS-BASELINE-v2.0` Rev A; R2 numbered guide 00–16; `nexus-social-shell-v16.html`; `nexus-v15-production-blueprint.md`.

---

## Approval & change control

| Field | Value |
|---|---|
| Owner | KOMAW / Owner |
| Version | 0.4 (`APPROVED`) |
| Ratified on | 2026-12-15 |
| Change log | 0.1 — initial spine, binds rules 01–06 · 0.2 — precedence aligned to the owner-stated five-layer order (`RD-026`, 2026-12-15); `baseline v2.0` layer removed (`BL-GAP-022`) · 0.3 — gate line `C-04` pointer updated to `[O]-10`; gate names remain `PENDING` (`O-6`, rules 00) · 0.4 — gate names ratified (`RD-037`); preflight block aligned to `RULES.md` §5 (`RD-042`, `MAP-C17` closed) · 0.4 Owner-ratified 2026-12-15 (KOMAW / Owner); content unchanged |
