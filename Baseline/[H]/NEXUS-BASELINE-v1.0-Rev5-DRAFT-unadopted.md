# NEXUS-BASELINE-v1.0 — Engineering Baseline (Revision 5)

**Baseline ID:** `NEXUS-BASELINE-v1.0`
**Revision:** 5 — owner decisions `[O]-01`…`[O]-08` applied; owner-stated precedence; identity from the owner corpus; program rules `00`–`06` remain `PROPOSED`
**Target repository:** `https://github.com/NexusAppBuilder/nexus-production.git`
**Status:** `PROPOSED` overall — with `APPROVED` lines where an owner decision ID is cited (`[O]-01`…`[O]-08`, `RD-021`); per-claim states follow `RULES.md` §4 (`APPROVED` · `PROPOSED` · `PENDING` · `OPEN` · `[GAP]` · `[H]`)
**Effective date:** 2026-12-15
**Owner:** Nexus Platform — Engineering
**Program:** NEXUS Global Production Engineering Program
**Priority:** Performance First · **Platforms:** Android + iOS (both in scope; Android ships first — `00` Program Direction) · **Quality target:** Global Grade · **Release strategy:** Staged Production

**Primary objective:** Build a fast, smooth, reliable, secure and commercially scalable Nexus platform **without sacrificing the existing product design and functionality.**

**Authority (Rev 5).** Owner-stated precedence (2026-12-15): **Owner written decision > Owner corpus > program rules 00–06 (`PROPOSED`) > R2 technical proposals > repository code (evidence only)** — see §2.1. Owner decisions applied: `[O]-01`…`[O]-07` and `RD-021` (commit `150b52a`, tag `v2.0-revB-partial`) plus `[O]-08` (OTP/SMS excluded entirely, owner, 2026-12-15). Program rules `rules/RULES.md` v0.2 + `00`–`06` (hash-verified 2026-12-15, 8/8 OK) remain `PROPOSED` working rules below the owner corpus; `RULES.md` §3's six-layer form (program rules above the corpus) is not the owner-stated order → `BL-GAP-022`.

**Evidence snapshots used:**

| Snapshot | What | Verified |
|---|---|---|
| S1 | R1 implementation worktree @ `85539970ce84cd1518910bf54ac7f2d98432a148` (dirty) + R2 worktree digest @ `691f456` (+14 edits) + R3 @ `c7d79fa` — the 18-document handoff bundle | 2026-12-09 (bundle) |
| S2 | Spec repository `NexusAppBuilder/Nexus-Platform-9a304783` @ `691f456` **fetched live** — `AGENTS.md` (615 lines), `00-INDEX.md`, `02-DEVELOPMENT.md`, `13-QA-RELEASE-GATES.md`, `15-LAUNCH-POSTLAUNCH.md`, `Nexus Production Upgrade Plan — Premium Android.md`, `README.md` | 2026-12-15 |
| S3 | **Target repo `NexusAppBuilder/nexus-production` — NOT READABLE** (see §1.2.1) | attempted 2026-12-15, 404 |

> **What this document is.** A *baseline* records three things (each claim carries a canonical state — §0.4.1): (a) the **as-is state** of the implementation as the latest evidence records it; (b) the **contracts** (invariants, decisions, gates, performance budgets) the repository must satisfy — `PROPOSED` unless an owner decision ID makes them `APPROVED`; and (c) the **rules of evidence** that decide when "done" is admissible. It governs every PR, migration, CI job and release of the **target repository**, under the program rules (`RULES.md` + `00`–`06`).
>
> **What this document is not.** It does not invent values absent from the sources. Where a value is needed for a gate but missing, it appears in §19 **Gap register** with status `OPEN`.
>
> **Provenance rule.** Every statement about code, schema, tests, specs, gates or budgets traces to S1 or S2 above. Nothing here was re-executed by the author: S1 is the snapshot of record; S2 was fetched and hashed on 2026-12-15; S3 could not be read.

---

## 0. Document control (the format itself)

This section defines the `NEXUS-BASELINE-vX.Y` format. Every future baseline MUST keep this section order and ID scheme; only the content of §§1–20 and the appendices changes.

### 0.1 Mandatory section order

| # | Section | Purpose | Freezable? |
|---|---|---|---|
| 0 | Document control | Defines the format and ID scheme | No (stable text) |
| 1 | Baseline declaration | Target repo, snapshots, source register, coverage | Yes |
| 2 | Normative language, precedence & ID scheme | How requirements and conflicts are read | No (stable text) |
| 3 | Frozen invariants | INV-01…INV-12, S-01…S-08, decisions, supersessions | Yes — class A |
| 4–8 | Domain baselines | Identity/session, privacy, money, product domains, clients | Yes |
| 9 | Data model & migration baseline | Schemas, migration state, naming, governance | Yes — class A |
| 10 | API & contract baseline | GraphQL-only public surface, pagination, idempotency | Yes |
| 11 | Build, toolchain & CI baseline | Versions, exact commands, pipeline | Yes |
| 12 | Quality gates & evidence baseline | G0–G8 exit criteria, DoD, evidence ledger | Yes |
| 13 | Performance baseline | Release targets, load targets, measurement rules | Yes |
| 14 | Security baseline | Rules, threats, stop conditions | Yes — class A |
| 15 | Release & platform baseline | Platform scope, staged rollout, launch timeline | Yes |
| 16 | Out of scope | Explicitly excluded | Yes |
| 17 | Change control & re-baseline | How to amend | Yes |
| 18 | Traceability & verification matrix | Item → requirement → gate → evidence | Yes |
| 19 | Gap register & open items | Honest debt and unresolved conflicts | Yes (living) |
| 20 | Ratification, revision log & provenance | Sign-off + hashes | Yes |

### 0.2 ID scheme

```
BL-<AREA>-<NNN>     requirement / decision / invariant added by this baseline
BL-INV-<nn>         mirrors source invariant INV-01…INV-12     (BL-INV-01 … BL-INV-12)
BL-INV-S<nn>        mirrors source system invariant S-01…S-08  (BL-INV-S01 … BL-INV-S08)
```
`AREA` ∈ `INV` · `IDN` identity & sessions · `PRV` privacy · `MNY` money · `FNC` product domains · `CLI` clients & realtime · `DB` data model · `API` API & contract · `BLD` build & CI · `QA` gates & evidence · `PERF` performance · `SEC` security · `REL` release · `OOS` out of scope · `CHG` change control · `GAP` open item.
`NNN` is allocated in blocks of 10 per area and **never reused**; a withdrawn requirement is marked `REMOVED` and kept.

Source identifiers are cited as-is and never renumbered: `INV-nn`, `S-nn`, `D-nnn`, `C-nn`, `FR-…`, `NX-nn`, `G0…G8`, `Phase 0…8`.

### 0.3 Normative language

| Word | Meaning | Escalation if violated |
|---|---|---|
| **MUST** | Absolute. Enforced in code, schema, or CI. | Blocking — PR rejected / gate fails |
| **MUST NOT** | Absolute prohibition. | Blocking |
| **SHOULD** | Expected default; deviation needs a written reason in the PR. | Non-blocking, logged |
| **MAY** | Genuinely optional. | None |
| **OPEN** | Value/decision not present in any approved source; placeholder until resolved (§19/§20). | Gate cannot be declared green |

### 0.4 Measurement-status legend (S1 evidence codes — a sub-column, not a claim state)

| Code | Meaning |
|---|---|
| `RV` | Runtime-verified — executed against a disposable DB/Redis in the 2026-12-09 engagement |
| `IS` | Implemented — statically verified by reading code; not executed |
| `P` | Partial — some code exists but the requirement is not fully met |
| `U` | Unverified — code path exists but the enforcement point could not be confirmed |
| `M` | Missing — no implementation found |
| `V` | Violated — implementation contradicts a normative rule |
| `UNMEASURED` | A target exists but no measurement has been recorded (`PERF-15`: never PASS without an artifact) |

> Status columns are as recorded in S1 (2026-12-09). No row is `RV` without an executed command in §12.6. **No CI run exists for the R1 tree.**

### 0.4.1 Canonical claim states (`RULES.md` §4, `00` "Decision states")

Every claim in this baseline carries exactly one canonical state. The S1 codes in §0.4 (`RV`, `IS`, `P`, `U`, `M`, `V`) are **measurement codes** recorded per row; they are not claim states. The word "frozen" used descriptively in older headings (e.g. §3) is superseded terminology: the claim's state is the one in §20.1 (`PROPOSED` until the owner ratifies).

| State | Meaning | May an agent act on it? |
|---|---|---|
| `APPROVED` | Owner ratified, in writing (name the decision ID) | Yes |
| `PROPOSED` | Written recommendation, not ratified | **No** — behind a flag or not at all |
| `PENDING` | Owner asked to decide; decision not received | No |
| `OPEN` | Two sources disagree; a conflict record exists | No |
| `[GAP]` | Source does not exist | **No — never invent** |
| `[H]` | Historical / superseded | No — reference only |

**Aliases** (`RULES.md` §4.1, display only): `[O]` → `APPROVED` · `[Q]` → `PENDING`/`OPEN` · `[P]` → `PROPOSED` · `[H]` → `[H]` · `[GAP]` → `[GAP]`. If an alias and a canonical state disagree in the same sentence, the **more restrictive** wins (`[Q]` beats `[O]`; `[GAP]` beats everything). An `[O]` without a named owner decision ID is treated as `PROPOSED`.

**Default state in this baseline:** a claim whose only source is a technical guide proposal (`AGENTS.md`, `docs/production-guide/` Parts 00–15, the upgrade plan, the prototype) is `PROPOSED`. It is `APPROVED` only where an owner decision ID is cited.

**Owner decision IDs** use the **`RD-` prefix** (`[O]-05`); legacy `D-xx` IDs from the bundle stay as recorded (`D-021` = `RD-021`). A decision cited as `[O]-nn` is an owner decision recorded at commit `150b52a` (tag `v2.0-revB-partial`) or an owner ruling of 2026-12-15 (§3.5).

### 0.5 Target-repository binding

| ID | Rule |
|---|---|
| `BL-REPO-001` | This file is the governing baseline for `https://github.com/NexusAppBuilder/nexus-production.git` and **MUST** be committed at that repository's root as `NEXUS-BASELINE-v1.0.md` (a copy in `docs/` is optional). |
| `BL-REPO-002` | Every plan or PR in that repository **MUST** state which program rule (01–06) governs each change (`GOV-08`) and which `BL-*` lines it touches; the Appendix A checklist is the merge checklist. |
| `BL-REPO-003` | The repository layout expected by the specs is `AGENTS.md §5`: `go.work`, `backend/cmd/{bff,social,dating,worker,admin,migrate,seed,vouchers}`, `backend/internal/{auth,identity,feed,posts,chat,media,ledger,market,dating,moderation,outbox,config}`, `backend/migrations/`, `backend/graphql/`, `apps/mobile/`, `apps/dashboard/`, `contracts/`, `deploy/`, `scripts/`, `docs/production-guide/evidence/`, `.github/workflows/`. Any other layout in the target repo is a Phase 0 finding, not a licence to diverge. |
| `BL-REPO-004` | Because the target repo could not be read (§1.2.1), the "as-is" columns in §§4–12 describe **R1** (`C:\Users\KoMaw\Documents\nexus`) — the only implementation snapshot that exists in evidence. If `nexus-production` already contains code, its first act is a Phase 0 audit (NX-06) against this baseline. |
| `BL-REPO-005` | This baseline is subordinate to the program rules: `rules/RULES.md` v0.2 + `rules/00`–`06` (all `PROPOSED`, hash-verified 2026-12-15). Where this file disagrees, the program rules win (see §2.1; `rules/NEXUS-RULES-APPENDIX-MAP.md` MAP-C01…C18). |

---

## 1. Baseline declaration

### 1.1 Target and snapshot

| Field | Value |
|---|---|
| **Target repository** | `https://github.com/NexusAppBuilder/nexus-production.git` |
| **Target repo visibility (2026-12-15)** | GitHub API `GET /repos/NexusAppBuilder/nexus-production` → **404 Not Found**; not listed under the connected GitHub account's repositories → **no read access from this session** |
| Owner's public repos (2026-12-15) | `NexusAppBuilder/Nexus-Platform` (empty, size 0) · `NexusAppBuilder/Nexus-Platform-9a304783` (specs: AGENTS.md, guide 00–16, prototype v6–v16, upgrade plan, 49 tree entries, default branch `main`, latest commit `691f456927` "chore: initial import of Nexus docs, production guide, and prototypes", 2026-12-07) |
| R1 — implementation | `main` @ `85539970ce84cd1518910bf54ac7f2d98432a148`, dirty: 182 staged deletions, 135 modified, 2 deleted, 25 untracked; `origin` = NexusHub HTTPS with an embedded PAT that returns 401 (revoked, still present) |
| R2 — specs (worktree snapshot) | `main` @ `691f456` + 14 uncommitted guide edits (as recorded 2026-12-09) |
| R3 — reports / context package | `main` @ `c7d79fa`; remote = the public `cmasoftwarecom-cell/Nexus` (40 files, scaffolds + reports, **no source**) |
| CI | **No CI run exists for the R1 tree.** No run ID is associated with the current source state |
| Program rules (2026-12-15) | `rules/RULES.md` v0.2 + `rules/00`…`06` v0.1 — all `PROPOSED`; `rules/SHA256SUMS` verified 8/8 OK; recorded in §20.4 |
| Owner decisions (2026-12-15) | `[O]-01`…`[O]-07` @ commit `150b52a` (tag `v2.0-revB-partial`); `[O]-08` OTP/SMS excluded (provisional ID); owner precedence order stated 2026-12-15 | read from the owner message; commit not readable in the sandbox |

#### 1.2.1 The target repo is not readable — statement of fact

- `git ls-remote https://github.com/NexusAppBuilder/nexus-production.git` → authentication prompt / refused; unauthenticated GitHub API → **404**.
- The connected GitHub connector lists only the account `mawsi-bot` (3 repos: `nexus_platform`, `drift-app`, `hasta-app`) — `nexus-production` is not among them.
- Therefore this baseline **cannot and does not claim** anything about the contents, branches, commits, CI or settings of `nexus-production`. See `BL-GAP-018`.

### 1.2 Repository map (never conflate)

| Ref | Role | State |
|---|---|---|
| **TARGET** `NexusAppBuilder/nexus-production` | The production repository this baseline governs | **Not readable** (404 / no access) |
| **R1** `C:\Users\KoMaw\Documents\nexus` | The implementation snapshot | HEAD `8553997`; implementation lives in the worktree, not GitHub |
| **R2** `C:\Users\KoMaw\Documents\Qoder\2026-12-02\d930abab` → published at `NexusAppBuilder/Nexus-Platform-9a304783` | Approved specs, guide 00–16, prototype | HEAD `691f456` + 14 uncommitted edits (S1); public repo @ `691f456` fetched 2026-12-15 (S2) |
| **R3** `R2/NEXUS-AGENT-EXECUTION/` | Reports + the 18-document context package | own repo @ `c7d79fa`; remote = public `cmasoftwarecom-cell/Nexus`; dirty |
| Public mirror | same as R3 | 40 files — do not audit it as the codebase |

Nested git repos inside R1 (untouched, out of scope): `NexusHub/`, `Nexus-SuperApp-/`, `.github/NexusHub/`.
Staged deletions in R1 — **do not unstage, no `git reset`/`restore`/`clean`**: `.env`, `.env.sms-test`, 180 `mobile/.dart_tool/chrome-device/*` files; local `.env` and `.env.sms-test` still exist on disk (untracked).

### 1.3 Source register

**Tier A — handoff bundle, 18 documents (S1, 2026-12-09, SHA-256 verified against the bundle's own `SHA256SUMS.txt`):**

| Document | Role in this baseline |
|---|---|
| `PROJECT-CONTEXT.md` | scope, repo map, blockers, read order |
| `SPECIFICATION-INDEX.md` | which doc governs what; C-1…C-15 conflict register |
| `SPECIFICATION-MANIFEST.md` | spec list, approval status, hashes (worktree) |
| `REPOSITORY-INVENTORY.md` | counts, paths, absent items |
| `FILE-INDEX.md` | path → module → spec → tests |
| `SYMBOL-INDEX.md` | verified file:line for key symbols |
| `REQUIREMENT-IMPLEMENTATION-MATRIX.md` | requirement → status → gap (54 rows) |
| `TECHNICAL-DEPENDENCY-MAP.md` | build order, NX DAG, gate mapping |
| `MASTER-ENGINEERING-BACKLOG.md` | NX-01…NX-16 with 10-field contract |
| `TEST-EVIDENCE-INDEX.md` | executed vs unverified; evidence contract |
| `PERPLEXITY-CONTEXT-PACK.md` | session primer (cross-check) |
| `PERPLEXITY-PHASE-PROMPTS.md` | Phase 0–8 prompts and task→gate cross-reference |
| `SESSION-STATE.md` | current handoff, held/open items |
| `HANDOFF-README.md` (= `README.md`, byte-identical, SHA-256 `641755980c18…`) | owner steps, bundle contract |
| `STARTUP-PROMPT.md` | session preamble + Phase 0 instruction |
| `SHA256SUMS.txt` | integrity of the bundle |
| `nexus-social-shell-v16.html` | **Frozen UX reference** (315,899 B; SHA-256 `5e032d324b11…`; 22 screen ids) — never ship as code |

**Tier B — authoritative spec texts fetched live from `NexusAppBuilder/Nexus-Platform-9a304783` @ `691f456` (S2, 2026-12-15):**

| File | Observed SHA-256 (first 12) | Bytes / lines | Use |
|---|---|---|---|
| `AGENTS.md` | `88d62b4aa375` | 33,742 B / 615 lines | **Normative** — precedence §0, invariants §3, layout §5, commands §6, style §7, tests §8, security §9, git §10, agent rules §11, DoD §12, gates+budgets §13, priorities §14, stop §15 |
| `docs/production-guide/00-INDEX.md` | `0ab1b4a46e37` | 22,345 B | decision register D-001…D-023, invariants, DoD |
| `docs/production-guide/02-DEVELOPMENT.md` | `4ea87011b732` | 19,401 B | layout, setup, migrations |
| `docs/production-guide/13-QA-RELEASE-GATES.md` | `d41aebcce792` | 28,654 B / 471 lines | G0–G8 exit criteria, test/load/security matrices, evidence templates |
| `docs/production-guide/15-LAUNCH-POSTLAUNCH.md` | `7f3e7a78a77b` | 25,195 B | T−21→T+30, go/no-go |
| `Nexus Production Upgrade Plan — Premium Android.md` | `d94756f9ec1c` | 27,194 B / 749 lines | Phases 0–8, performance budget §4.2, release gate checklist |
| `README.md` (repo) | `63b9a3bf5584` | 17 B | placeholder |

**Hash drift note (S2 vs manifest):** the public repo @ `691f456` is the 2026-12-07 commit. The manifest (S1) describes the **2026-12-09 worktree**, where AGENTS.md, 02-DEVELOPMENT.md and 13-QA-RELEASE-GATES.md had been edited but not committed (manifest prefixes `950016dfd910`, `4d959a6279e8`, `cdae8b83a9a1`). The baseline text used here is the **public commit**; the later worktree edits are not available (`BL-GAP-019`). Where the two could differ, the manifest's summaries in Tier A are used as the record of the later state.

**Not attached / not fetched:** guide Parts 01, 03–12, 14 — referenced by path/hash only (`BL-GAP-001`).

### 1.4 Coverage statement

**Covered and frozen:** invariants INV-01…12 and S-01…08; decision register digest; precedence and conflict rules; identity/session rules; privacy rules; ledger & payment rules; product-domain as-built status; client & realtime status; database & migration state; API/topology rules; build/CI commands and versions; the G0–G8 gate definitions + exit criteria; performance release & load targets; security rules and prohibited actions; NX-01…NX-16 dependency order; conflicts C-1…C-15; open decisions.

**Not covered:** guide Parts 01, 03–12, 14 text; the actual contents of `nexus-production` (unreadable); pricing catalogue of Part 11; SLO alert thresholds of Part 10; store metadata.

### 1.5 Program constraints (binding)

| ID | Constraint |
|---|---|
| `BL-INV-001` | **Performance First** — no design may be accepted that trades a §13 budget for convenience; a slower path requires a ratified §17 amendment. |
| `BL-INV-002` | **No functionality regression** — existing product design and functionality are preserved; the baseline is corrective, not a redesign. |
| `BL-INV-003` | **Android + iOS, Global; Android ships first** — owner decision `[O]-03` (`C-03` closed). `AGENTS.md §0` "Android-only" is a technical-guide proposal and is superseded. |
| `BL-INV-004` | **Global Grade** — the §12 gate ladder applies from the first production release, not "later". |
| `BL-INV-005` | **Staged Production** — staged rollout within G8: e.g. Play 5% → 25% → 100% with 24 h observation each (Part 13 §10.2 sign-off template). |
| `BL-INV-006` | **Server authority** — tier, cost, balance, privacy, block/report, 18+ gates are enforced server-side; the client is never the enforcement point (`AGENTS.md §4`). |
| `BL-INV-007` | **Specs outrank code** on rules; the repository outranks the guide on facts — report drift, never silently fix either side (`AGENTS.md §0`). |
| `BL-INV-008` | **No claim without evidence** — commit SHA + CI run ID + test output (§12.4). |

---

## 2. Normative language, precedence & ID scheme

### 2.1 Precedence order (owner-stated, 2026-12-15 — top wins)

```
Owner written decision
  > Owner corpus (Identity v1.2/v1.3, Building Documents v1.0, Location / Nearby, Abuse & Offline-First)
    > program rules 00–06 (PROPOSED — below the corpus until ratified)
      > R2 technical proposals (AGENTS.md, production guide, blueprints, prototype)
        > repository code (evidence only)
```

| Layer | What belongs there | In this baseline |
|---|---|---|
| 1 | **Owner written decision** — `[O]-01`…`[O]-08`, `RD-021` (§3.5) | highest authority |
| 2 | **Owner corpus** — Identity v1.2 / Detailed Technical Summary (v1.2 + v1.3), Building Documents v1.0, Location / Nearby, Abuse & Offline-First, ဆုံးဖြတ်ချက် အတည်ပြုချက် | §4 identity follows the corpus; verbatim file text `[GAP]` until uploaded |
| 3 | **Program rules** — `RULES.md` v0.2 + `00`–`06` (`PROPOSED`) | working rules, **below the corpus** (owner ruling 2026-12-15) |
| 4 | **Technical guide proposals** — R2 numbered guide 00–16 (incl. `AGENTS.md`), blueprints, prototype | `PROPOSED` only |
| 5 | **Repository code** | evidence of what exists (S1 `as-built` columns); **never** authority |

- A lower layer **MUST NOT** override a higher one. Repository code is evidence, never authority.
- Within one layer two sources disagree → the item is `OPEN`, a conflict record is filed, no averaging, no silent pick.
- `RULES.md` §3's six-layer form (program rules above the owner corpus) is **superseded for this baseline** by the owner-stated order; the program text itself is left for a `00` fix (`BL-GAP-022`).
- The six-layer form of Rev 4 §2.1 and the `AGENTS.md §0` precedence of Rev 3 §2.1 are both superseded.

### 2.2 Source-ID → baseline-ID map

| Source family | Count | Frozen in | Cite as |
|---|---|---|---|
| `INV-01`…`INV-12` | 12 | §3.1 | `BL-INV-01`…`BL-INV-12` |
| `S-01`…`S-08` | 8 | §3.2 | `BL-INV-S01`…`BL-INV-S08` |
| `D-001`…`D-023` | 23 | §3.3 | `D-nnn` |
| `C-1`…`C-15` | 15 | §19.1 | `C-nn` |
| `FR-…` | 33 | §4–§10 | `FR-…` |
| `NX-01`…`NX-16` | 16 | §18 | `NX-nn` |
| `G0`…`G8` | 9 | §12.1 | `G<n>` |

A requirement is **met** only when its status is `RV`, or `IS` with a rationale accepted in review — and per §12 a gate is green only with SHA + CI evidence.

---

## 3. Frozen invariants (class A — cannot be waived by a PR)

> Every change must preserve all twelve product invariants. Each maps to an automated test; removing a test without an owner decision is a violation (`AGENTS.md §3`).

### 3.1 Product invariants

| ID | Invariant | Enforcement point (required) | As-built status (R1) |
|---|---|---|---|
| `BL-INV-01` | Free-tier composer exposes exactly Feeling, Photo, Nearby | client tier state + server `kind` allowlist | `U` — no verified server allowlist; no tier state model → NX-13 |
| `BL-INV-02` | Business tier always exposes the Business composer tab | explicit tier state, not CSS/visibility tricks | `M` — tier entitlement model absent → NX-13/NX-03 |
| `BL-INV-03` | Free tier has no points UI anywhere | server `tier` drives UI; never infer from local flags | `P` — not tier-gated; `paywall.dart` sells coins in-app (C-6) → NX-04 |
| `BL-INV-04` | Business posts appear only in Nearby, never For You | query filter + DB guard + insert-time check | `U` — no verified `is_business` filter → NX-03 |
| `BL-INV-05` | Business post cost = `round(reach_km × 10)`; 0.4 / 0.8 / 1.5 km → 4 / 8 / 15 points | server pricing function only | `M` — no pricing function verified → NX-03 |
| `BL-INV-06` | Insufficient balance disables posting and shows Contact Nexus | server rejects `POINTS_INSUFFICIENT`; UI reflects it | `U` — error code not verified → NX-03 |
| `BL-INV-07` | Verification 10,000 MMK one-time; boost 50 points | server-configured entitlements, not UI flags | `P` → NX-03/NX-04 |
| `BL-INV-08` | Location stored/displayed at township level only | township FK/string; **no geo columns**; API validation | `V` — `geography(Point,4326)` in `002_dating.sql`; radar `dating.go:142` → C-15, NX-12 |
| `BL-INV-09` | Groups, referrals, events free for both tiers | no tier check on those mutations | `M` — features absent → backlog post-NX-06 |
| `BL-INV-10` | One phone ↔ one account; migration 1 per 30 days with 24 h cancel | device binding service + DB constraints | `P` — phone unique in `001_social.sql`; no 30 d/24 h enforcement; rebind doesn't invalidate old sessions → NX-07 |
| `BL-INV-11` | Dating: 3 openers, 7-day dormancy, remotely configurable | `ops.remote_config` + server logic; never hardcode in app | `P` — no `ops` schema → NX-03/NX-06 |
| `BL-INV-12` | Dating requires 18+ | server-side attestation record + gate before any dating mutation | `P` — gate unverified → NX-06 |

### 3.2 System invariants (apply to every line of code)

| ID | Invariant | As-built status (R1) |
|---|---|---|
| `BL-INV-S01` | **Ledger:** points move only through balanced double-entry postings (`sum = 0`) in a transaction with an idempotency key. Wallets never go negative. No direct `UPDATE ledger.balances`. | `P` — `017_ledger_posting.sql` untracked/unapplied; handlers reach DB directly → NX-03 |
| `BL-INV-S02` | **Privacy:** no `latitude` / `longitude` / `geography(Point)` anywhere; no GPS permission; email stored hashed; analytics exclude content and suppress aggregates below 20 users. | `V` — C-5 plaintext email, C-15 geo → NX-12 |
| `BL-INV-S03` | **Auth:** tokens verified server-side on every request; refresh tokens rotate; reuse burns the family; device key hash binds the session. | `P` — no rotation/reuse-burn; `auto_code_hash` never read; F-1 → NX-02/NX-07 |
| `BL-INV-S04` | **Isolation:** services own their schemas; social code never writes `ledger`/`market`; money changes go through the ledger service/function. | `U` — single `cmd/api`, no service boundary → NX-08 |
| `BL-INV-S05` | **Admin:** every admin write audited with actor, before/after, reason, request ID; RBAC enforced server-side. | `M` — no admin API/dashboard → NX-10 |
| `BL-INV-S06` | **Migrations:** forward-only; applied files are immutable; destructive changes use expand → contract across releases. | `V` — 012–017 untracked; 001/009 modified; runner re-applies all → NX-09 |
| `BL-INV-S07` | **Secrets:** no secret in the repo, logs, chat, screenshots, or error messages. Required secrets fail boot; there are no defaults. | `P` — `.env*` on disk; `DEVICE_AUTH_SECRET` falls back to `JWT_SECRET` → NX-05 |
| `BL-INV-S08` | **Evidence:** no task is "done" without commit SHA + CI run ID + test output (§12.4). | `M` — no CI run for this tree → NX-06/NX-11 |

### 3.3 Decision register digest (`00-INDEX.md §4`, lines 98–120)

| Status | Decisions |
|---|---|
| Ratified | D-001 Go/Postgres · D-002 schemas + PostGIS · D-003 GraphQL BFF as the only public API · D-004 Firebase void · D-005 dating isolation/18+ · D-006 township-level only, no lat/lng · D-007 double-entry points · D-008 pricing `round(reach_km×10)` · D-009 10,000 MMK verification / 50-pt boost · D-010 one phone/account, 1 migration/30 d + 24 h cancel · D-011 3 openers / 7-day dormancy · D-012 18+ self-declaration at launch · D-013 Myanmar-first ARB · D-015 single-owner dashboard with RBAC scaffolding · D-020 English docs / Myanmar UI · D-022 Flutter Web dashboard · D-023 GCP KMS + Play Integrity |
| Proposed | D-014 manual settlement at launch · D-016 single-VPS blue/green · D-017 R2 object storage · D-018 media moderation pipeline · D-019 15-min access + rotating refresh |
| **Open** | **D-021 store payments — blocks G8** |

### 3.4 Known supersessions (do not reintroduce the old option — `AGENTS.md §0`)

| ID | Supersession |
|---|---|
| `BL-INV-020` | **Super Dashboard is Flutter Web** in `apps/dashboard` (D-022, owner directive 2026-12-05). The React/Vite/TS stack in Part 07 and the `npm` dashboard commands in the upgrade plan are superseded. **Do not run `npm`, do not create a React app, do not use Playwright.** |
| `BL-INV-021` | **Both platforms are in scope** (`GOV-01`; `00` Program Direction): **Android ships first**; iOS sequencing is `C-03` closed by `[O]-03`; an iOS deferral is a recorded owner decision, never a default (`01` §3). (`AGENTS.md §0` "Android-only" is a technical-guide proposal, superseded by the program direction.) |
| `BL-INV-022` | **Backend is Go + PostgreSQL/PostGIS + Redis + R2.** The Firebase/Firestore option (v7 gap report B3) is void (D-004). |
| `BL-INV-023` | **The HTML prototype is a UX reference.** Never ship it, embed it in a WebView, or port its `localStorage`/DOM logic as production code. |
| `BL-INV-024` | A ratified decision is frozen; changing one is a class-A amendment (§17). A `PROPOSED` decision is not a mandate until ratified. |
| `BL-INV-025` | While **D-021 is open**: no in-app purchase UI, no store submission whose purchase flow contradicts the chosen option (`AGENTS.md §14`). |

---

### 3.5 Owner decision register (2026-12-15)

| ID | Decision | State | Source |
|---|---|---|---|
| `[O]-01` | **Stack** — Go + GraphQL BFF + Flutter Web dashboard + GCP KMS | `APPROVED` — closes `C-01` | `150b52a` / tag `v2.0-revB-partial` |
| `[O]-02` | **Location** — personal profile township-only; precise coordinates not stored | `APPROVED` | same |
| `[O]-03` | **Platform** — Android + iOS, Global; Android ships first | `APPROVED` — closes `C-03` | same |
| `[O]-04` | **Attestation** — risk signal, not a hard gate; GCP KMS + Play Integrity; **App Attest provider `[Q]`** | `APPROVED` (provider `[Q]`) — closes `C-06` | same |
| `[O]-05` | **ID namespace** — `RD-` prefix | `APPROVED` | same |
| `[O]-06` | **Store payments (`RD-021`)** — remains `OPEN`; blocks G8 and store builds | `OPEN` | same |
| `[O]-07` | *not described in the 2026-12-15 owner summary* | `[GAP]` — read from `150b52a` | owner to confirm |
| `[O]-08` | **OTP/SMS excluded entirely** — no OTP or SMS authentication path (including email-OTP recovery), no phone column, `/auth/otp/*` → 404 | `APPROVED` (provisional ID assigned by engineering) | owner message 2026-12-15 |
| Owner order | **Precedence** — Owner written decision > Owner corpus > R2 technical proposals > code (evidence only); program rules `PROPOSED` sit below the corpus | `APPROVED` | owner message 2026-12-15 |

- `[O]-08` is the next free `[O]` number; the owner may re-number it.
- Owner statement "other checklist items approved" (2026-12-15) is reflected per block in §20.1; items without a named decision ID keep their per-claim state and are not promoted to `APPROVED` (`GOV-04`).

## 4. Identity, onboarding & session baseline

### 4.1 Identity model — owner corpus (Identity v1.2 + Detailed Technical Summary) — `APPROVED` (owner, 2026-12-15)

> **Source:** owner message 2026-12-15 summarising the owner corpus (`Baseline/IDENTITY-DESIGN-GUIDE-v1.2.md`). The corpus file itself is not readable in this sandbox session — exact quotes are `[GAP]` until it is uploaded; the substance below is owner-stated. Corpus outranks `AGENTS.md` (§2.1 layer 2 vs layer 4).

| # | Rule (owner corpus) | State |
|---|---|---|
| 1 | Sign-in methods: **Google / Apple / Guest only** — Android: Google + Guest; iOS: Google + Apple + Guest | `APPROVED` |
| 2 | **No phone OTP/SMS, no phone column**; `/auth/otp/*` routes return **404** — and (owner ruling `[O]-08`) **no OTP system at all, including email-OTP recovery** | `APPROVED` |
| 3 | Onboarding: mandatory **custom ID** 4–16 chars, lowercase alphanumeric, reserved list rejected, Unicode lookalikes rejected; concurrent registration yields exactly one success | `APPROVED` |
| 4 | **One active device per account**; self-serve migration **1× per 30 days**, **24-hour cancel window**; further migrations through support | `APPROVED` |
| 5 | A successful rebind invalidates the old device | `APPROVED` |
| 6 | **Guest** accounts exist with documented limits (exact limit list `[GAP]` — quote from corpus) | `APPROVED` / detail `[GAP]` |
| 7 | **QR phone transfer**: valid 120 s, single-use | `APPROVED` |
| 8 | **Account deletion**: 30-day cooldown | `APPROVED` |
| 9 | **Logout** clears the session only | `APPROVED` |
| 10 | Access token **15 minutes** (EdDSA target) | `APPROVED` |
| 11 | Refresh token: opaque, rotating, reuse detection revokes the whole family; **TTL `PENDING` (`O-13`)** — no number approved | `APPROVED` / TTL `PENDING` |
| 12 | Device key hash binds the session (S-03) | `APPROVED` (corpus) |
| 13 | Google ID tokens and Apple identity tokens verified server-side (issuer, audience, expiry, signature) | `PROPOSED` (from `AGENTS.md §9`; not restated in the summary) |
| 14 | Staff access: separate identity — **argon2id + TOTP**, HttpOnly cookie + CSRF, Cloudflare Access | `PROPOSED` (from `AGENTS.md §9`; not restated in the summary) |

> **As-built is evidence only (§2.1 layer 5).** Under the corpus identity model (§4.1) the R1 rows that rely on phone columns, phone OTP or email OTP are **violations to remove** — owner ruling `[O]-08`: no OTP/SMS at all → NX-02 / NX-07 / NX-12.

### 4.2 As-built (R1) vs approved

| Capability | As-built | Status |
|---|---|---|
| Phone registration, one phone per account | `handleRegister` `auth.go:108`; unique phone `001_social.sql` | `P` — **to remove** (corpus: no phone column); `phone_verified=true` set with no phone proof (`auth.go:202`) |
| Device login | `handleDeviceLogin` `auth.go:161`; lookup by `device_id` only (177–180) | `V` — **F-1 account takeover** with `device_id` + phone → NX-02 |
| Email/OTP recovery → rebind | `handleRecover` 213 → `handleRecoverConfirm` 268; Redis OTP 6 digits / 10 min / `GetDel` / constant-time | `RV` (historical evidence) — **removed requirement** (`[O]-08`: no OTP/SMS at all) |
| Google sign-in | `social_login.go:74/128`; verification in `internal/gauth` | `P` — audience check unverified |
| Apple sign-in | not verified | `P` — Apple path unverified |
| Telegram / social linking | `social_login.go:181/317/350` | `IS` — tests not executed |
| Session model (D-019: 15 min + rotating refresh) | `jwt.go:16–18` 24 h / 30 d HS256; `handleRefresh` signs access only | `V` — C-3 → NX-07 |
| Logout / deletion / migration | `state.dart:152` logout (client-only); deletion via DSR `dsr.go:435` | `P` — no server logout/revocation → NX-07 |

### 4.3 Frozen requirements

| ID | Requirement |
|---|---|
| `BL-IDN-001` | Device login **MUST** require proof of possession of a per-device key — never `device_id` + phone alone. Today `(device_id, phone)` yields a valid session (**F-1**, `auth.go:177–192`). |
| `BL-IDN-002` | Proof **MUST** be a nonce + timestamp-window challenge; the server stores only a hash; replayed or stale nonces **MUST** be rejected (recommended design A2, NX-02). |
| `BL-IDN-003` | A successful rebind **MUST** invalidate the old device (old device → 401). |
| `BL-IDN-004` | `auto_code_hash` (written at `auth.go:134/304`) **MUST** be compared during device login — it is written and never read. |
| `BL-IDN-005` | Rotating `DEVICE_AUTH_SECRET` **is not** a device-unbind mechanism while F-1 exists (runbook §4.1 is wrong until NX-02). |
| `BL-IDN-006` | Owner decision D-1…D-3 (design option for F-1) is **OPEN**; A2 is the recorded recommendation. |
| `BL-IDN-010` | **REMOVED in Rev 5** — email/OTP recovery flow (was: 6-digit OTP, 10-min TTL, single-use). Owner ruling `[O]-08`: no OTP/SMS system at all. |
| `BL-IDN-011` | **Guest accounts exist** (owner corpus): Android — Google + Guest; iOS — Google + Apple + Guest. No phone column, no phone number stored. `AGENTS.md §1` "no guest" is superseded by the corpus. |
| `BL-IDN-012` | `phone_verified` **MUST NOT** be set `true` without a verified proof. |
| `BL-IDN-013` | Recovery **MUST** re-bind the device and respect INV-10 — 1 migration / 30 days, 24-hour cancel window. |
| `BL-IDN-020` | Access tokens **MUST** be EdDSA JWT with **15-minute** TTL; refresh tokens **MUST** be opaque, rotating, **30 days**, reuse burns the family, server-side revocation (D-019, S-03) → NX-07. |
| `BL-IDN-021` | A server-side logout endpoint **MUST** exist and invalidate the refresh token. |
| `BL-IDN-022` | Revoked sessions **MUST** be rejected on every request, not only at refresh. |
| `BL-IDN-023` | Migration limits (INV-10) **MUST** be enforced in the database, not only in handler logic. |
| `BL-IDN-030` | Every dating mutation **MUST** be behind a server-verified 18+ gate (INV-12; D-012 self-declaration at launch; D-005 dating isolation/18+). |
| `BL-IDN-031` | Onboarding **MUST** issue a unique **custom ID** (4–16 chars, lowercase alnum, reserved list rejected); duplicate under concurrency must yield exactly one success and `register.id_taken` for the loser (Part 13 §2.2). |
| `BL-IDN-032` | Staff/admin identities are separate from user identities (argon2id + TOTP, HttpOnly cookie + CSRF, Cloudflare Access) — never reusable as user login. |
| `BL-IDN-033` | **CLOSED in Rev 5** — `SEC-02` vs email/OTP recovery: owner corpus + `[O]-08` settle it — no OTP/SMS at all (including email OTP); `/auth/otp/*` → 404; the R1 path is removed. `BL-GAP-020` closed. |
| `BL-IDN-034` | Guest accounts are permitted with documented limits (owner corpus; exact limits `[GAP]` to quote from `IDENTITY-DESIGN-GUIDE-v1.2.md`). |
| `BL-IDN-035` | QR phone transfer: valid 120 s, single-use (owner corpus). |
| `BL-IDN-036` | Account deletion: 30-day cooldown (owner corpus). |
| `BL-IDN-037` | Logout clears the session only (owner corpus). |
| `BL-IDN-038` | Refresh token: opaque, rotating, reuse detection revokes the whole family (`SEC-03`); **TTL `PENDING` (`O-13`)** — no number approved. |
| `BL-IDN-039` | **No OTP/SMS system at all** (`[O]-08`): no OTP or SMS authentication path, no email-OTP fallback, no phone column; `/auth/otp/*` returns 404 (`SEC-02`, `SEC-P1`). |

---

## 5. Privacy & data-handling baseline

| ID | Requirement | As-built | Status |
|---|---|---|---|
| `BL-PRV-001` | **No `latitude` / `longitude` / `geography(Point)` anywhere; no GPS permission; no map-SDK dependency.** Township string/FK only (INV-08, S-02, D-006). | `002_dating.sql` stores `geography(Point,4326)`; radar uses it at `dating.go:142` | `V` — C-15 → NX-12 |
| `BL-PRV-002` | **Email stored hashed.** | `016_email_recovery.sql` adds plaintext `email` + unique `lower(email)` | `V` — C-5 → NX-12 |
| `BL-PRV-003` | Media **MUST** be re-encoded server-side to strip EXIF (including GPS); validate MIME and size; scan before public. | local-disk upload; no EXIF strip, no scan | `P` → NX-15 |
| `BL-PRV-004` | Analytics: no content, no identifiers beyond pseudonymous UUIDs; **suppress aggregates below 20 users**; dating data never joins to social reports. | no suppression guard verified | `M` → NX-12 |
| `BL-PRV-005` | Device identifier **MUST NOT** live in backup-eligible storage; Android `allowBackup=false` / data-extraction rules. | device id in `shared_preferences`; manifest lacks `allowBackup` | `M` → NX-13 |
| `BL-PRV-006` | Data-subject export & delete exist (FR-DSR-01). | `dsr.go` 127/360/400/435/483; 2 tests not executed | `IS` — propagation unverified |
| `BL-PRV-007` | Logs carry method/path only — no tokens, no PII; **do not log request bodies for auth, chat, dating or media endpoints**. | `logMiddleware` `server.go:335` logs method/path | `IS` |
| `BL-PRV-008` | Media goes presign → direct PUT/POST → server-complete → worker re-encode/scan; **bytes never proxy through the BFF**. | local disk (`uploads.go:29/97`) | `P` → NX-15 |
| `BL-PRV-009` | Evidence files and reports carry **no** secret, DSN, token or PII; masked output only. | rule | — |
| `BL-PRV-010` | `OTP_DEBUG=1` is development-only; the dev top-up endpoint returns 404 when off — never run with it on outside development. | `coins.go:128` | `IS` |
| `BL-PRV-011` | Display name is a nickname, not a legal name; no phone numbers stored. | spec rule | — |

---

## 6. Money, ledger & payments baseline

### 6.1 Ledger (S-01, D-007)

| ID | Requirement |
|---|---|
| `BL-MNY-001` | Every balance change **MUST** be a balanced (debits = credits, `sum = 0`) double-entry posting inside one transaction with an **idempotency key**. Only that path may write `ledger.balances`. Wallets never go negative. |
| `BL-MNY-002` | Migration `017_ledger_posting.sql` (~1,065 lines) is **untracked and has never been applied in evidence**. It **MUST NOT** be applied until NX-03 reviews it and NX-09 tracks it. |
| `BL-MNY-003` | Handlers (`coins.go`, `market.go`, `payments.go`) **MUST NOT** write ledger balances directly — today they reach the DB directly (`coins.go` 16/36/93). |
| `BL-MNY-004` | A double-spend attempt **MUST** fail under concurrency (`-count=50`, `TestBoostDoubleSpend` pattern); a replayed idempotency key **MUST** return the original entry. No such test has been executed. |
| `BL-MNY-005` | The dev top-up endpoint **MUST** return 404 in production (`OTPDebug` off) — NX-03 verifies. |
| `BL-MNY-006` | Manual adjustments go through `ops.adjust_points` with a reason and audit; above threshold requires dual control. |
| `BL-MNY-007` | Schema-level invariant tests: no journal entry with `sum(postings.amount) <> 0`; crafted insert cannot make a wallet negative; `ops.audit_log` rejects updates (Part 13 §2.3). |

### 6.2 Pricing & entitlements

| ID | Rule |
|---|---|
| `BL-MNY-010` | Business post price = `round(reach_km × 10)`; 0.4 → 4, 0.8 → 8, 1.5 → 15. Server function only; 0, 3, 5, 100 rejected (Part 13 §2.1). |
| `BL-MNY-011` | Insufficient balance → disabled UI **and** server rejection with `POINTS_INSUFFICIENT`; the UI shows Contact Nexus. |
| `BL-MNY-012` | Page verification = 10,000 MMK one-time; boost = 50 points; both server-configured. |
| `BL-MNY-013` | No points UI on free tier (INV-03) — server `tier` drives the UI. |

### 6.3 Payments (D-021 OPEN, D-014 proposed, C-6)

| ID | Requirement |
|---|---|
| `BL-MNY-020` | **D-021 (store payments) is OPEN** and **blocks launch (G8)**: the manual "Contact Nexus to buy Points" flow conflicts with Google Play Payments policy and Apple 3.1.1 when shipped in the store apps. **No store submission until it is closed.** No in-app purchase UI may be added. |
| `BL-MNY-021` | Option **A (store billing)**: adapter per Part 14 §10 — server verifies purchase with Google/Apple, inserts `market.payment_events` idempotently, credits with key `store:<transactionId>`, acknowledges within the store deadline; tests for replay and refund notifications. |
| `BL-MNY-022` | Option **B/C (sell outside the apps)**: written payments-counsel approval recorded in the decision register, all purchase CTAs/links removed from store builds, review notes prepared. |
| `BL-MNY-023` | Build ledger, vouchers, boosts and business posts independently of store billing — they are not blocked. |
| `BL-MNY-024` | As-built payments: payment intents `payments.go` 49/108/146; subscriptions `subscriptions.go` (11 handlers); Stripe webhook signature verification **unverified** (`payments_test.go` not executed). D-014 (manual settlement) is **PROPOSED**. |
| `BL-MNY-025` | `cmd/vouchers` and `cmd/seed` do not exist (FR-SEED-01) — voucher flows per Part 11 are not implemented. |

---

## 7. Product domains baseline (as-built status, 2026-12-09)

| Domain | As-built evidence | Status | Gap / task |
|---|---|---|---|
| Feed & posts | `social.go` 54/96/185; offset-style pagination | `P` | INV-04 filter unverified; cursor pagination → NX-06/NX-08 |
| Reactions / comments | `social.go` 204/285/342 | `IS` | not executed |
| Friends / follow | `social.go:150` | `IS` | not executed |
| Profile / `me` | `profiles.go:16`; `auth.go:378` | `IS` | test unexecuted |
| Chat threads / messages | `chat.go` 87/181/232/281 | `P` | no WebSocket, no offline queue → NX-13 |
| Whisper (TTL) | `whisper.go` 162/237/315/351/452/489; Redis TTL | `IS` | dormancy worker absent; no `ops` schema → backlog |
| Dating (radar/swipe/whisper/age gate) | `dating.go` 63/87/142/278/296/420/485 | `IS` | INV-08 geo `V`; 18+ gate unverified → NX-12/NX-06 |
| Market products/orders/ratings | `market.go` 39/112/168/271/307 | `IS` | may touch ledger outside S-01 path → NX-03 |
| Notifications | `notifications.go` 23/51/68 | `IS` | FCM absent → NX-13 |
| Moderation (birth date, report, block) | `moderation.go` 72/124/233/285/315 | `IS` | 18+ enforcement unverified |
| DSR export / delete | `dsr.go` 127/360/400/435/483 | `IS` | propagation unverified |
| Uploads | `uploads.go` 29/97 | `P` | no R2, no EXIF strip, no scan → NX-15 |
| Attestation (Play Integrity / DeviceCheck) | `attest.go` 32/63 + `attest/devcheck.go` | `P` | D-023 KMS unverified; dating gate only |
| Groups / events / referrals | — | `M` | INV-09; not scheduled until post-NX-06 |
| Analytics events | no event pipeline found | `M` | Part 12; suppression guard → NX-12 |

| ID | Requirement |
|---|---|
| `BL-FNC-001` | A domain marked `IS` may not be cited as working until an executed test or CI run exists. |
| `BL-FNC-002` | Every domain mutation that touches another schema's tables **MUST** respect S-04 — not enforceable in the single binary → NX-08. |
| `BL-FNC-003` | Business-tier gating (INV-01…04, INV-07) **MUST** be server-enforced before G4. |

---

## 8. Client, realtime & dashboard baseline

### 8.1 Target stack — `APPROVED` by `[O]-01` (`C-01` closed)

| Layer | Technology |
|---|---|
| Mobile | Flutter (Android first), Dart 3, GraphQL client, secure storage, FCM |
| Super Dashboard | **Flutter Web** (`apps/dashboard`), admin GraphQL client |
| API | Go GraphQL BFF (`gqlgen`), REST only for auth/media/health, WebSocket subscriptions |
| Services | `nexus-bff`, `nexus-social`, `nexus-dating`, `nexus-worker` from one Go module |
| Data | PostgreSQL 16 + PostGIS 3.4, Redis 7, Cloudflare R2 + CDN |
| Edge | Nginx, Cloudflare (origin cert, WAF/rate limits), systemd, blue/green deploy |
| CI/CD | GitHub Actions, GHCR, signed AAB |

> **State:** `APPROVED` — owner decision `[O]-01` (commit `150b52a`, tag `v2.0-revB-partial`): stack = **Go + GraphQL BFF + Flutter Web dashboard + GCP KMS**; `C-01` CLOSED. `[O]-01` is the governing statement; table rows below that `[O]-01` does not name (PostgreSQL 16 + PostGIS, Redis 7, R2, Nginx, GitHub Actions…) remain the R2 guide proposal (`PROPOSED`) until confirmed.

### 8.2 As-built mobile (R1 `mobile/`, 17 Dart lib files, 5 test files)

| Item | As-built |
|---|---|
| Deps | `riverpod`, `http`, `sentry`, `device_info_plus`, `shared_preferences`, `image_picker`; SDK `>=3.5.0 <4.0.0` |
| Auth state | access token in memory only (`state.dart:38`); `NexusApi` REST client + models + `ApiError` (`api.dart`) |
| Device identity | `device_identity.dart` — `nx-<slug>-<144-bit>` persisted in `shared_preferences` |
| Screens | `main.dart` (AuthGate → NexusShell), `shell.dart`, `screens.dart` (Social, Dating, Market, Chat), `login.dart`, `auth_screens.dart`, `profile_page.dart`, `profile_settings.dart`, `paywall.dart`, `dating_ui.dart`, `social_login.dart`, `phone.dart`, `theme.dart`, `widgets.dart`, `api/attest.dart` |
| Localization | no `.arb`, hardcoded strings — `V` vs D-013 → NX-13 |
| Secure storage / offline queue / FCM | absent → NX-13 |
| Android manifest | no `allowBackup` / `dataExtractionRules` → NX-13 |
| Tests | 5 files / 33 declarations; no `integration_test/`; no golden tests |

| ID | Requirement |
|---|---|
| `BL-CLI-001` | Tokens **MUST** be persisted in secure storage, never `shared_preferences` (FR-MOB-01). |
| `BL-CLI-002` | All user-facing strings **MUST** go through ARB (`l10n`), Myanmar first, English fallback (D-013). No hardcoded copy. |
| `BL-CLI-003` | Android manifest **MUST** set `allowBackup=false` / data-extraction rules excluding device identity (FR-MOB-02). |
| `BL-CLI-004` | Offline outbox + FCM delivery **MUST** exist before G3; message lifecycle: local outbox → pending render → WS send with idempotency key → ACK → delivered/read; retry without duplicates. |
| `BL-CLI-005` | Paywall **MUST** follow D-021 — no in-app purchase CTA in store builds until decided (C-6). |
| `BL-CLI-006` | Theme tokens **MUST** come from the prototype's design tokens; no raw hex colours or ad-hoc spacing (`AGENTS.md §7`). |
| `BL-CLI-007` | Flutter app layout: `apps/mobile/lib/{app,core,features,graphql,l10n}`; feature-first `features/<name>/{data,domain,presentation}`; widgets never call the API directly. |
| `BL-CLI-010` | Realtime transport (WebSocket subscriptions) is required by the target; **none** exists today. |
| `BL-CLI-011` | Flutter Web admin dashboard (`apps/dashboard`, D-022, D-015) with server-side RBAC and audit on every write (S-05); **absent** (C-10) → NX-10. |
| `BL-CLI-012` | Dashboard widgets contain **no** authorization logic; the admin API enforces RBAC. Hiding a button is UX, not security. |
| `BL-CLI-013` | Dashboard deployment: static `build/web` served from `/opt/nexus/admin` by Nginx behind Cloudflare Access with SPA fallback; admin API loopback-only (`AGENTS.md §6.5`). |

### 8.3 Frozen UX reference

| ID | Rule |
|---|---|
| `BL-CLI-020` | `nexus-social-shell-v16.html` (SHA-256 `5e032d324b11…`) is the **frozen UX floor — 22 top-level screen ids**: `auth`, `register`, `device-blocked`, `home` (+`feedScroll`), `chats`, `chat`, `profile`, `discover`, `discover-nearby`, `business`, `business-page`, `business-claim`, `group`, `settings`, `privacy`, `dating`, `dating-config`, `device-migration`, `infra-panel`, `localization`, `moderation`. **Never production code.** |
| `BL-CLI-021` | Design tokens: `--primary:#FD013E` (sampled from `logo.png`); light/dark via `data-theme`; Noto Sans Myanmar with 1.75 line-height. Any screen MUST resolve colours through tokens. |

---

## 9. Data model & migration baseline

### 9.1 As-built migrations (R1 `migrations/`, 17 files)

| File | Purpose | Tracked |
|---|---|---|
| `001_social.sql` | `social` schema, users, posts, chat base; unique phone | **modified** |
| `002_dating.sql` | `dating` schema; PostGIS `geography(Point,4326)`; RLS via `app.dating_access` | yes |
| `003_market_ledger.sql` | `market` + `ledger` schemas | yes |
| `004_chat.sql` | Chat tables | yes |
| `005_social_logins.sql` | `identity` schema, social logins | yes |
| `006_moderation.sql` | Reports / blocks | yes |
| `007_payments.sql` | Payments tables | yes |
| `008_subscriptions.sql` | Subscriptions | yes |
| `009_seed_demo_data.sql` (+ `.bak`) | Demo seed | **modified** |
| `010_notifications.sql` | Notifications | yes |
| `011_market_categories.sql` | Categories | yes |
| `012_whisper_channels.sql` | Whisper channels | **untracked** |
| `013_tachilek_seed.sql` | Township seed | **untracked** |
| `014_tachilek_radar_seed.sql` | Radar seed | **untracked** |
| `015_device_auth.sql` | `device_id`, `auto_code_hash NOT NULL DEFAULT ''`, partial unique `uniq_users_device_id` | **untracked** |
| `016_email_recovery.sql` | plaintext `email` + unique `lower(email)` | **untracked** |
| `017_ledger_posting.sql` | Ledger posting (~1,065 lines) | **untracked, never applied in evidence** |

| Fact | Value |
|---|---|
| Schemas present | `social`, `dating`, `market`, `ledger`, `identity` — **no `ops` schema** (C-11) |
| Roles | `deploy/init-roles.sql`: `nexus_social`, `nexus_dating`; grants via `init-roles.sh` |
| Applied state | **unknown for any shared DB**; only a disposable DB was migrated (001–016 only) in Round 2 |
| Runners | `cmd/migrate` (env-only; applies all, records filenames) vs `scripts/migrate.sh` (psql; re-applies all) — they disagree; `version/up/down` subcommands do not exist (C-7) |

### 9.2 Target conventions (`AGENTS.md §7`, §6.3 — frozen)

| ID | Requirement |
|---|---|
| `BL-DB-001` | **Migrations are forward-only; applied files and the migrations table are immutable** (S-06). Production **never** runs `down`. Fix forward with a new numbered migration. |
| `BL-DB-002` | Target migration surface starts at **`012`** after `identity.schema_version = 11` (Part 03); do not renumber history (`AGENTS.md §6.3`). |
| `BL-DB-003` | Every schema PR includes a rollback note and the **fresh-migrate** output: `go run ./cmd/migrate up` on an empty DB, then `go test -tags=integration ./... -count=1` (CI job `migrate-fresh`). |
| `BL-DB-004` | `017_ledger_posting.sql` **MUST NOT** be included in a fresh-migrate run until NX-03 approves it and NX-09 tracks it. |
| `BL-DB-005` | **One** migration runner only (`go run ./cmd/migrate version|up|down 1`); the other is deleted or wrapped. |
| `BL-DB-006` | `ops` schema and `ops.remote_config` are required by D-002 / INV-11 and do not exist (C-11). |
| `BL-DB-007` | Schema isolation per S-04 is a target invariant; unenforced in the single binary. |
| `BL-DB-008` | Destructive DDL: add nullable/new → backfill → switch reads → drop later (expand → contract across releases). |
| `BL-DB-009` | Integration tests call `resetDB` → `FlushDB`: dedicated DB and Redis only; never a shared/dev Redis. |
| `BL-DB-010` | `email` → `email_hash` via expand/contract (NX-12) without breaking existing users' recovery. |
| `BL-DB-011` | The dating geo column **MUST** be removed and replaced by township references; radar distance computation removed (NX-12). |
| `BL-DB-012` | `device_id` remains the login key only until NX-02 replaces it with proof-of-possession. |
| `BL-DB-020` | **UUIDv7 primary keys; `timestamptz` UTC; `bigint` for MMK and points; never float.** |
| `BL-DB-021` | Naming: `idx_`, `uq_`, `fk_`, `ck_` prefixes; plural snake_case tables; `citext` for custom IDs. |
| `BL-DB-022` | Every new table: grants for `nexus_app` (least privilege), RLS where tenant/user-scoped, `created_at`, and an index supporting its primary query. |
| `BL-DB-023` | Fresh-DB rule (Part 13 §1.3): every integration run applies **all migrations from 001** against an empty database; a migration that cannot run from zero is rejected even if it works locally. |
| `BL-DB-024` | Schema-level invariant queries (Part 13 §2.3) run after fresh migrate and after seeding: unbalanced journal entries = 0; wallet cannot go negative; `ops.audit_log` rejects updates. |

---

## 10. API & contract baseline

### 10.1 Public surface (D-003, `AGENTS.md §4`)

| ID | Requirement |
|---|---|
| `BL-API-001` | **One public API: GraphQL** (`gqlgen`; schema-first in `contracts/`). Do **not** add a new REST endpoint except **auth, media and health** (Part 05). |
| `BL-API-002` | WebSocket subscriptions are part of the public surface; the **worker** reads the outbox and pushes FCM/APNs; BFF never contains domain logic that belongs in social/dating. |
| `BL-API-003` | Topology: `Flutter → BFF :8080 → social :8081 / dating :8082 (loopback only)`; admin API `:8090` loopback behind Cloudflare Access + Nginx; `Flutter Web dashboard → admin API` only. |
| `BL-API-004` | Client may call only `/graphql`, `/auth/*`, `/media/*`, WS. Client never touches the DB or calls services directly. |
| `BL-API-005` | C-1/C-2 (REST vs GraphQL; single `cmd/api` vs services) are recorded as **owner decisions** in the S1 bundle — but the normative `AGENTS.md §4` is explicit (GraphQL only). Until the owner rules otherwise, this baseline follows `AGENTS.md`. |

### 10.2 Contract rules

| ID | Requirement |
|---|---|
| `BL-API-010` | **Cursor pagination only**; stable sort key `(created_at, id)`; **no offset pagination** (`AGENTS.md §7`). |
| `BL-API-011` | Every mutation that moves money requires `Idempotency-Key` (UUIDv7) and server-side replay handling. |
| `BL-API-012` | Schema-first: additive changes only within a release window; removals/renames require the Part 05 compatibility policy and owner-approved deprecation. |
| `BL-API-013` | Contract tests (Part 13 §2.4): schema snapshot diff (removal/rename fails unless `schema-approved` + client-compat note); persisted-query validation; complexity/depth limit returns `query_too_complex`; every documented error code has a test that produces it. |
| `BL-API-014` | Errors: typed domain errors with stable codes; never return raw `pq`/`pgx` errors to clients. |
| `BL-API-015` | Authorization: IDOR probes on every `byId` resolver (table test, every PR, G2); role × resource authorization matrix per Part 08. |
| `BL-API-016` | Rate limits: 10/min + 60/h on auth (G1 tests: exceed each limit, assert 429 and no bypass via header/IP spoof). |
| `BL-API-017` | As-built (R1) is the **violation** of this target: 78 REST routes (`server.go:102–173`), stdlib `net/http`, no SDL/gqlgen, no WebSocket — C-1/C-2, `V`. Fix via NX-08. |
| `BL-API-018` | Health/readiness: `/healthz` + `/readyz` on the BFF (Phase 1). As-built: `handleHealth`/`handleHealthz`/`handleReady` at `server.go:404/409/415`. |
| `BL-API-019` | Client IP **MUST** be taken from a trusted-proxy allowlist; as-built `clientIP` (`server.go:293`) trusts the first `X-Forwarded-For`. Rate limits as-built: single 120/min per-IP bucket (`ipLimited`, `server.go:283–307`). |

---

## 11. Build, toolchain & CI baseline

### 11.1 Versions (normative pin vs as-built)

| Tool | Normative (`AGENTS.md §6`) | As-built (R1) | Note |
|---|---|---|---|
| Go | **1.27.x** | `go.mod` `go 1.26.0` | C-9 drift |
| Flutter | **3.47.x** CI pin; local 3.50.x tolerated | `pubspec.yaml` SDK `>=3.5.0 <4.0.0`; owner local 3.50.1 | C-9 drift |
| Production host Go | 1.22.2 — **never build there**; cross-compile | — | rule |
| Node | 22 — **only for repository tooling** | — | **no `npm` for dashboard** |
| Docker | required (dev compose: `deploy/docker-compose.dev.yml` db + redis) | host has no docker on PATH; PG16 at `C:\Program Files\PostgreSQL\16\bin`; WSL Redis | |
| PostgreSQL / Redis | 16 + PostGIS 3.4 / 7 | Round 2: PG 16.15 `:55432`, Redis 7 `:6380`, destroyed | |

### 11.2 Exact commands (`AGENTS.md §6` — frozen)

```bash
# 0. local dependencies
docker compose -f deploy/docker-compose.dev.yml up -d db redis

# 1. backend
cd backend
go mod download
gofmt -l .                                  # must print nothing
go vet ./...
go test ./... -race -count=1
go build ./...
go run ./cmd/bff                            # reads NEXUS_* env; fails fast if secrets missing
go test -tags=integration ./... -count=1    # needs NEXUS_TEST_DB_DSN

# 2. migrations
go run ./cmd/migrate version
go run ./cmd/migrate up
go run ./cmd/migrate down 1                 # LOCAL/DEV ONLY

# 3. mobile
cd apps/mobile
flutter pub get
flutter analyze --fatal-infos
dart format --output=none --set-exit-if-changed lib test
flutter test
flutter run --flavor dev -t lib/main.dart --dart-define=API_URL=http://10.0.2.2:8080/graphql
flutter build appbundle --release --flavor prod --build-name=1.0.0 --build-number=10042 \
  --dart-define=API_URL=https://api.nexus.mm/graphql
flutter test integration_test -d <device-id>

# 4. dashboard (Flutter Web — authoritative)
cd apps/dashboard
flutter pub get && flutter analyze --fatal-infos && flutter test
flutter build web --release --base-href=/admin/ \
  --dart-define=ADMIN_API_URL=https://admin.nexus.mm/graphql

# 5. contracts / codegen / preflight
go generate ./...
bash scripts/check-generated.sh             # must report no diff
bash scripts/preflight.sh                   # environment + repo sanity

# 6. one-shot local verification
bash scripts/preflight.sh
(cd backend && gofmt -l . && go vet ./... && go test ./... -race -count=1)
(cd apps/mobile && flutter analyze --fatal-infos && flutter test)
(cd apps/dashboard && flutter analyze --fatal-infos && flutter test)
bash scripts/check-generated.sh
```

### 11.3 Repo & codegen rules

| ID | Requirement |
|---|---|
| `BL-BLD-001` | Generated code (`*.gen.go`, gqlgen output, `*.g.dart`, `*.graphql.dart`) is **committed**; never hand-edit; `scripts/check-generated.sh` must show no diff. |
| `BL-BLD-002` | Do not add top-level directories or new services without an owner-approved ADR in Part 01. |
| `BL-BLD-003` | A missing script named in `AGENTS.md §6` is a **Phase 0 blocker** — record it; do not fabricate its output. |
| `BL-BLD-004` | Signing: `android/key.properties` is local-only and gitignored; CI decodes the keystore from secrets and fails closed. Verify the upload certificate SHA-256 is `76cefa0bd66dbec47838d0b0770ea0942bf89881a8a9f00a461b04c7f689a79f` before release. Never commit a keystore or password. |
| `BL-BLD-005` | Production host Go is 1.22.2 — never build there; cross-compile. |
| `BL-BLD-006` | **No `npm`, no React app, no Playwright** (D-022 supersedes Part 07 / upgrade plan dashboard commands). |
| `BL-BLD-007` | Secret env: `NEXUS_` prefix or root-only `/etc/nexus/*.env` (mode 0600); as-built reads unprefixed `DATABASE_URL`, `JWT_SECRET`, `DEVICE_AUTH_SECRET` — C-8 drift. |
| `BL-BLD-008` | Migrations commands per §11.2; production never `down`. |

### 11.4 CI (required jobs — Part 13 §13)

| ID | Requirement |
|---|---|
| `BL-BLD-020` | CI enforces: lint / vet / staticcheck / govulncheck, unit + integration tests, **fresh-DB migrate**, schema diff, Flutter tests (CI goldens only, Linux), Flutter **dashboard** widget + `integration_test` on Chrome (not Playwright), secret scan. |
| `BL-BLD-021` | As-built: `.github/workflows/ci.yml`, `release.yml` exist; duplicate root `ci.yml` (C-12); **no CI run exists for the R1 tree**. |
| `BL-BLD-022` | Local green is necessary, not sufficient: a gate requires the CI run for the exact SHA being shipped. |
| `BL-BLD-023` | Flutter golden tests run **only in CI (Linux)** with bundled Myanmar fonts; never regenerate goldens on Windows. |
| `BL-BLD-024` | Never skip, disable or delete a failing test to make CI pass; no `--no-verify`; no `t.Skip` without a linked issue and expiry date. |

---

## 12. Quality gates & evidence baseline

### 12.1 Gate ladder G0–G8 — **exit criteria** (Part 13 §9.1 — `PROPOSED`; gate names `PENDING` `O-6`; numeric thresholds `C-04 OPEN`)

| Gate | Theme | Exit criteria (evidence required) | Approver |
|---|---|---|---|
| **G0** | Foundations | CI runs lint/vet/staticcheck/govulncheck/tests; fresh-DB migrate passes; dev compose boots; backup+restore drill passes; secrets scan clean; staging exists | Eng lead |
| **G1** | Identity | G0 closed; Google+Apple verification tests (positive/negative); onboarding incl. custom-ID race; refresh rotation + reuse burn; device bind + 1/30-day migration + 24h cancel; session revocation; rate limits on auth; mobile onboarding journey passes on 2 devices | Eng lead + Product |
| **G2** | Social core | G1 closed; post create (3 kinds); media pipeline with EXIF strip; For You excludes business posts; Nearby township behavior; likes/comments; block/mute; report intake + P1 quarantine; feed load test meets SLO; IDOR and upload abuse tests pass | Eng lead + T&S lead |
| **G3** | Chat | G2 closed; chat open/send idempotency; offline queue and reconnect exactly-once; WS auth; block enforcement; push delivery on 2 platforms; dormancy job; chat load test (1,000 sockets) meets delivery SLO | Eng lead |
| **G4** | Business & money | G3 closed; tier gating; ledger invariants; pricing 4/8/15; double-spend test; voucher issue/redeem; boost lifecycle; verification flow; receipt generation; reconciliation day-1 empty; dashboard money screens with RBAC + audit; month-end dry run | Eng lead + Owner |
| **G5** | Growth | G4 closed; referral attribution server-side; group create; event interest; growth events emitted and visible; no PII in analytics; **k≥20 suppression verified** | Product + Eng |
| **G6** | Dating (flag) | G5 closed; 18+ gate enforced; dating profile/photos; like/match canonical; 3 openers / 7 days config-driven; dating isolation from social reports; moderation coverage for dating reports; staffing confirmed | T&S lead + Product |
| **G7** | Hardening | G6 (or dating explicitly deferred in writing); **pentest complete**; all critical/high fixed and retested; load at 2× peak within SLO; **DR drill meets RTO 2 h / RPO 15 m**; accessibility + localization pass; dashboards/alerts live; on-call staffed; runbooks drilled | Eng lead + Owner |
| **G8** | Launch | G7 closed; store listings approved; **staged rollout plan**; status page; support macros; privacy policy published; final go/no-go signed; rollback rehearsed in prod-like env; **D-021 closed** | Owner |

| ID | Rule |
|---|---|
| `BL-QA-001` | **No gate in G0–G8 can pass on the 2026-12-09 evidence.** No CI run exists for this tree; G0 is "not started". |
| `BL-QA-002` | The upgrade plan's **9-item checklist (G1–G9) is a checklist, not a second gate system** — it maps onto G0–G8; never report "G9 passed". |
| `BL-QA-003` | A gate can be reopened if a post-release incident reveals a gap (recorded in the same evidence file, with a regression test). |
| `BL-QA-004` | Dating may remain behind a flag past G8 if moderation staffing is not ready (signed "deferred in writing" note in the G7 evidence file; flag tested at G6). |

> **State (`00` "Gate sequence"):** the sequence Design → Build → Security → Performance → Release → Staged rollout is `APPROVED`; gate **names and numeric thresholds are `PENDING` owner ratification (`C-04`, `O-6`)**. The `G0–G8` names and exit criteria above come from Part 13 (technical guide) and are `PROPOSED`; the mapping of `G0–G8` onto the canonical six-stage sequence is a proposal, not ratified. A gate closes only on evidence that is (a) produced by a command or device run, (b) reproducible, and (c) linked from the gate file (`REL-13`); an unmeasurable target **MUST NOT** be marked PASS (`REL-P2`).

### 12.2 Gate execution procedure (Part 13 §9.2)

1. Author opens `docs/production-guide/evidence/Gx.md` from the §12.4 template and fills every row with a link or command output.
2. CI run for the candidate SHA must be green; SHA + run ID recorded at the top.
3. Manual evidence (device matrices, exploratory charters, dashboard screenshots with timestamps) attached or linked.
4. Approver reviews; **any missing row = gate open**; approver signs with name, role, date.
5. Only then does the roadmap stage advance or the production deploy proceed.

### 12.3 Requirement roll-up (S1 matrix — 54 rows)

| Bucket | Count |
|---|---|
| Runtime-verified (`RV`) | 3 — auth register/recovery/rebind path only |
| Implemented-static (`IS`) | 14 |
| Partial (`P`) | 17 |
| Unverified (`U`) | 4 |
| Missing (`M`) | 9 |
| Violated (`V`) | 7 |

Violations requiring owner action: INV-08/S-02 geo (C-15), S-02 email (C-5), S-06 migrations, S-03/F-1, FR-AUTH-02, FR-AUTH-06/C-3, FR-API-01/C-1–C-2, FR-L10N-01/C-4.

### 12.4 Definition of done (`AGENTS.md §12` — five conditions)

1. **Code/config** merged to `main` via a linked PR with a diff limited to the task.
2. **Tests** at the required level (`AGENTS.md §8`), green in CI for the final SHA.
3. **Evidence file** at `docs/production-guide/evidence/<item-id>.md` (or `evidence/<item-id>.md`) with: item/PR, commit SHA, CI run URL/ID; commands run + result; tests added and what they prove; manual verification where UI; timestamp (UTC).
4. **Rollback note** (one paragraph) for anything touching schema, infra, money or auth.
5. **Docs updated** in `docs/production-guide/` when behaviour or contract changed.

> A local green run is not evidence. A chat statement is not evidence. A screenshot without a commit SHA is not evidence.

```markdown
# evidence/<item-id>.md
- Item / PR:
- Commit SHA:
- CI run:
- Migration version:
- Commands + result:
- Tests added:
- Manual verification:
- Known issues:
- Rollback note:
- Docs updated:
- Approver / date:
```

**Gate evidence file template (Part 13 §10.1):** header (Candidate SHA, CI run, Migration version, Environment) + Automated evidence table (Suite | Command | Result | Artifact) + Manual evidence table (Check | Tester | Date | Notes) + Exceptions/known issues + Sign-off (Engineering / Product / Owner).
**Release sign-off (Part 13 §10.2):** App SHA/tag · backend SHA · gates closed G0–G8 (links) · test summary · known issues · rollout plan (e.g. Play 5% → 25% → 100%, 24 h observation each) · rollback slot · approvals.

### 12.5 Required test level by change type (`AGENTS.md §8`)

| Change | Required tests |
|---|---|
| Pure logic (pricing, validation, JWT claims, cursors) | unit, table-driven; fuzz where input is parsed |
| Resolver/service behaviour | unit + integration against real Postgres |
| DB migration | fresh migrate from zero + schema-invariant queries + rollback note |
| Money/points/boost | concurrency double-spend + ledger balance assertions + idempotency replay |
| Auth/session/device | positive and negative token tests + refresh reuse burn + migration limit |
| Feed/ranking | business-post exclusion, block exclusion, pagination duplicate-free |
| Flutter UI | widget test + integration journey on a device; golden only for visual regressions |
| Dashboard UI | widget test + `integration_test` on Chrome + RBAC denial test via API |
| GraphQL contract | schema diff + persisted-query validation + client codegen diff |
| Performance-sensitive path | budget check (§13), EXPLAIN for the query |

### 12.6 Executed evidence ledger (what is actually verified)

| Run | Environment | Command | Result | Evidence |
|---|---|---|---|---|
| Auth suite (Round 2) | Disposable PostgreSQL 16.15 `127.0.0.1:55432` + Redis 7 `127.0.0.1:6380` (WSL); migrations **001–016 only**, 017 excluded; destroyed afterwards | `go test ./internal/api -run 'TestEmailRecovery\|TestDeviceLogin'` | **7 passed, 0 failed, 0.643 s** — register → 202 → recover → confirm → rebind → new device 200 / old device 202 | `STAGE1-ROUND2-REPORT.md` |
| Credential revocation probe | GitHub API (no cluster) | PAT user probe | **401** → revoked; anonymous 404 | `STAGE1-ROUND2-REPORT.md` |

**Nothing else has been executed.** No full `go test ./...`, no `flutter analyze`/`flutter test`, no CI run, no fresh-migrate for 001→017, no load test, no restore drill. Round 2's environment no longer exists.

**Test inventory (static):** 41 Go test files — 188 `func Test*` (23 files / 98 functions in `backend/internal/api`); 5 Dart files — 33 declarations; no `integration_test/`; no goldens.

### 12.7 Stop conditions (`AGENTS.md §15`)

Stop work and report immediately if: about to violate an invariant or §9; a command would touch production data, credentials or shared infrastructure without explicit owner authorization; the repository state is unexpected; a claim cannot be verified with a command or test; a required decision is missing (D-021, D-022, pricing, dating parameters). Report: what you were doing, the blocker, the evidence, the options, the exact next decision needed.

---

## 13. Performance baseline (targets `PROPOSED` — `C-04 OPEN`; all `UNMEASURED` on the R1 tree)

> **Source:** `AGENTS.md §13` and Part 13 §6.1, §3.3, §6.3. The upgrade plan §4.2 notes these are **proposed release targets** — not measured performance of the current app. Status column = measurement state. **Claim state:** `PROPOSED` — `PERF-02`: budget values MUST come from an `APPROVED` decision; the numeric sets conflict (`C-04 OPEN`), so no number here is approved and none may be used as a gate target until the owner ratifies. The open decision is also recorded as `O-14` (NFR + RTO/RPO).

### 13.1 Release targets (proposed values — `C-04 OPEN`)

| ID | Metric | Release target | Measured? |
|---|---|---|---|
| `BL-PERF-001` | Cached first feed render | ≤ 500 ms | `UNMEASURED` |
| `BL-PERF-002` | Critical API p95 | ≤ 300 ms | `UNMEASURED` |
| `BL-PERF-003` | Cold app startup | ≤ 2.5 s | `UNMEASURED` |
| `BL-PERF-004` | Warm app startup | ≤ 1.2 s | `UNMEASURED` |
| `BL-PERF-005` | Scroll | 60 FPS target on low-end Android | `UNMEASURED` |
| `BL-PERF-006` | Crash-free sessions | ≥ 99.8% at release (halt floor 99.5%) | `UNMEASURED` |
| `BL-PERF-007` | Thumbnail display | ≤ 1 s on a normal test network | `UNMEASURED` |
| `BL-PERF-008` | Chat local send feedback | ≤ 100 ms | `UNMEASURED` |
| `BL-PERF-009` | Duplicate messages after retry | 0 | `UNMEASURED` |

### 13.2 Load-test targets (staging, production-like hardware — Part 13 §6.1)

| Scenario | Load | Target |
|---|---|---|
| Feed read | 200 rps sustained, 10 min | p95 < 400 ms, error < 0.5% |
| Post create | 50 rps | p95 < 500 ms |
| Chat send (WS) | 1,000 concurrent sockets, 20 msg/s each | delivery p95 < 3 s, no dropped messages |
| Business post | 20 rps | p95 < 700 ms, ledger balanced |
| Media presign | 50 rps | p95 < 200 ms |
| Mixed soak | 2× expected peak, 2 h | no memory growth > 10%, no error budget burn |
| Spike | 0→5× peak in 60 s | recovers within 2 min, no crash |

**Capacity verification before G8 (Part 13 §6.3):** Postgres connections < 70% of max, no lock waits > 1 s; Redis memory < 70% with steady evictions = 0; Node CPU < 70% at p95 load; outbox lag < 5 s under load; p95 latency within SLO for the whole soak.

### 13.3 Rules

| ID | Requirement |
|---|---|
| `BL-PERF-010` | Measure on a **named physical Android device, network profile and dataset**; record the setup in the evidence file. |
| `BL-PERF-011` | Myanmar network reality: weak-network (throttled 3G 400 kbps / 300 ms RTT; flaky 20% loss) tests are mandatory for chat, feed pagination and media upload; a feature that only works on Wi-Fi is not done. |
| `BL-PERF-012` | If no physical device is available, report **unverified** rather than estimate. |
| `BL-PERF-013` | A change to a performance-sensitive path attaches before/after measurements + EXPLAIN for the query. |
| `BL-PERF-014` | Release targets are stricter than steady-state alert thresholds; both are tracked (Part 13). |
| `BL-PERF-015` | No number may be quoted as achieved performance until measured; the `UNMEASURED` state is the baseline today. |
| `BL-PERF-016` | `PERF-02`: a budget value **MUST** come from an `APPROVED` decision — today none is; every §13 number is `PROPOSED`. The measurement obligation (`PERF-01`, `PERF-03`, `PERF-04`, `PERF-15`) is independent of the numbers and remains binding: both platforms (`PERF-04`; `PERF-P7` prohibits deferring iOS measurement), device profiles, artifacts with device/build SHA/date. |

### 13.4 Accessibility / localization thresholds (Part 13 §3.3)

| Check | Criterion |
|---|---|
| Contrast | text ≥ 4.5:1, large text ≥ 3:1 in both themes |
| Text scaling | 1.3× system font: no clipped labels, no overlap (375 pt width) |
| Myanmar rendering | line-height 1.75; no clipped ascenders/descenders |
| Tap targets | ≥ 44 × 44 pt |
| Motion | theme crossfade ~220 ms; reduce-motion respected |
| Device matrix | Android 10 / 12 / 14; low-end 2 GB RAM; Wi-Fi / 4G / throttled 3G / flaky; locale `my_MM`, `en_US` |

---

## 14. Security baseline

> **Rule 04 governs; owner decision `[O]-04` settles attestation.** Attestation is a **risk signal, not a hard gate**; GCP KMS + Play Integrity continue; **App Attest provider is `[Q]`** (open). `C-06` is CLOSED by `[O]-04`. Canonical security rules `rules/04-security-privacy.md` (`SEC-01`…`SEC-20`, `SEC-P1`…`SEC-P8`; `PROPOSED`) remain in force below the corpus; `SEC-02` is reinforced by `[O]-08` (no OTP/SMS at all). This section restates the `AGENTS.md §9` proposal; where they differ, `04` + the corpus win.

### 14.1 Rules (normative — `AGENTS.md §9`)

| ID | Rule |
|---|---|
| `BL-SEC-010` | Secrets come from env (`NEXUS_` prefix) or root-only files (`/etc/nexus/*.env`, 0600). Never in code, tests, fixtures, logs or commits. |
| `BL-SEC-011` | Never print a token, password, JWT, refresh token, private key or full env dump; mask `Authorization`, `Cookie`, `eyJ…`, `AKIA…`. If a secret is exposed: stop, do not repeat it, report the exposure path. |
| `BL-SEC-012` | Required secrets **fail boot**; there are no defaults. As-built: `DEVICE_AUTH_SECRET` falls back to `JWT_SECRET` (`config.go:210–215`) — S-07 violation → NX-05. |
| `BL-SEC-013` | Do not log request bodies for auth, chat, dating or media endpoints. |
| `BL-SEC-014` | Access tokens: EdDSA JWT 15 min; refresh opaque, rotating, 30 days, reuse detection burns family. |
| `BL-SEC-015` | Google/Apple tokens verified server-side (issuer, audience, expiry, signature); client claims never trusted. |
| `BL-SEC-016` | One active device per account; migration self-serve once per 30 days with 24 h cancel. |
| `BL-SEC-017` | Staff access: separate identity, argon2id + TOTP, HttpOnly cookie + CSRF, Cloudflare Access in front. |
| `BL-SEC-018` | No GPS, no device location permission, no coordinates; never add `latitude`, `longitude`, `geography`, or map-SDK dependencies. |
| `BL-SEC-019` | Email stored as a hash; no phone numbers; display name is a nickname. |
| `BL-SEC-020` | Media: strip EXIF (incl. GPS) by re-encoding server-side; validate MIME and size; scan before public. |
| `BL-SEC-021` | Analytics: no content; pseudonymous UUIDs only; suppress aggregates < 20 users; dating data never joins social reports. |
| `BL-SEC-022` | Price, cost, balance and credit are server-authoritative; ignore client-supplied amounts. Every money mutation is a balanced ledger entry with an idempotency key. |
| `BL-SEC-023` | Manual adjustments via `ops.adjust_points` with reason + audit; above threshold requires dual control. Every admin read of sensitive data and every admin write is audited; RBAC server-side. |

### 14.2 Prohibited actions (hard stop — `AGENTS.md §9`)

`git push --force` · rewriting shared history · amending pushed commits · `DROP`/`TRUNCATE` on production · deleting backup/WAL files · `rm -rf` on data directories · disabling RLS, the ledger trigger or the audit trigger · editing an applied migration or the migrations table · adding a third-party SDK that collects location, contacts or advertising IDs · submitting a store build that contradicts the resolved payments option (D-021).

### 14.3 Security testing programme (Part 13 §7)

| Activity | Tool / method | Frequency | Gate |
|---|---|---|---|
| Secret scan | gitleaks | every push | G0 |
| Dependency CVEs | govulncheck, osv-scanner | every PR + nightly | G0 |
| SAST | staticcheck + gosec | every PR | G0 |
| DAST baseline | OWASP ZAP against staging | nightly + pre-G7 | G7 |
| Authorization matrix | test per role × resource | every PR | G2–G6 |
| IDOR probes | another user's IDs on every `byId` resolver | every PR | G2 |
| Rate-limit tests | exceed each limit → 429, no bypass via headers/IP spoof | every PR | G1 |
| Token abuse | replay, alg=none, wrong aud, expired, revoked | every PR | G1 |
| Upload abuse | wrong MIME, oversized, polyglot, EXIF location | every PR | G2 |
| Webhook forgery | unsigned / replayed / oversized payloads | every PR | G4 |
| Independent pentest | external firm, grey-box, staging + prod read-only | once before G7 | G7 |

**Remediation SLA:** critical 72 h · high 7 days · medium 30 days · low next release. G7 cannot close with an open critical/high; a retest letter is required evidence.

### 14.4 Active P0 risks (evidence-backed, 2026-12-09)

| ID | Risk | Evidence | Task |
|---|---|---|---|
| `BL-SEC-100` | **F-1** — device login authenticates on `device_id` alone; `(device_id, phone)` = account takeover; 144-bit id in backup-eligible `SharedPreferences`; no revocation | `auth.go:177–192`; `auto_code_hash` written 134/304, never compared | NX-02 |
| `BL-SEC-101` | **Secrets** — local `.env` + `.env.sms-test` on disk; R1 `origin` embeds a PAT that returns 401; rotations C-01 JWT, C-02 payment, C-03/C-04 DB open; runbook §4.1/§4.4 wrong about device rebinding | `SESSION-STATE.md` | NX-05 |
| `BL-SEC-102` | **Money integrity** — 017 untracked/unapplied; no ledger package; S-01 unverified; Stripe + coins UI live in-app while D-021 open | `017_ledger_posting.sql`, `paywall.dart`, `coins.go` | NX-03 / NX-04 |
| `BL-SEC-103` | **Session model** — 24 h access, 30 d non-rotating refresh, no denylist; rebind leaves old tokens valid | `jwt.go:16–18`, `auth.go:353` | NX-07 |
| `BL-SEC-104` | **Privacy** — plaintext email + unique lower(email); geo coordinates; local uploads without EXIF strip; device id in backup-eligible prefs | `016:4–7`, `002_dating.sql`, `uploads.go` | NX-12 / NX-13 / NX-15 |
| `BL-SEC-105` | **Rate limits / XFF** — single 120/min bucket; trusts first `X-Forwarded-For` | `server.go:283–307` | NX-14 |
| `BL-SEC-106` | **CI evidence** — no green run for `8553997` or the worktree; duplicate root `ci.yml` | `.github/workflows/` | NX-11 |

### 14.5 Cryptography & attestation (as-built)

`internal/crypto` — AEAD Encrypt/Decrypt/Rewrap with masterkey, AWS KMS, GCP KMS, HTTP providers; **D-023 = GCP KMS + Play Integrity** (KMS setup unverified). Attestation nonce + verify (`attest.go:32/63`, `/auth/attest*`) — dating gate only; 4 tests not executed. OTP comparison constant-time, single-use via Redis `GetDel`. JWT HS256 with static secret (as-built) → target EdDSA.

### 14.6 Session stop rules (external agents)

- Source not readable at a stable SHA → return exactly `BLOCKED: source not accessible at a stable SHA.`
- No phase authorization → no code changes; report the drift.
- Never commit, push, rotate credentials, execute migrations, touch production, or modify staged deletions without explicit owner authorization.
- Before writing: read AGENTS.md, the relevant guide part, the target files, their tests, any related migration/contract; restate the change in one sentence and list files to touch.

---

## 15. Release & platform baseline

### 15.1 Phase → task → gate mapping (frozen)

| Phase | Theme | Backlog items |
|---|---|---|
| Phase 0 | Baseline audit | NX-06 |
| Phase 1 | Foundation | NX-01, NX-05, NX-07 (partial), NX-09, NX-11 |
| Phase 2 | Identity | NX-02, NX-07 |
| Phase 3 | Social core | NX-08, NX-10 (partial), NX-13 (partial), NX-16 |
| Phase 4 | Chat | NX-13 (partial) |
| Phase 5 | Business | NX-03, NX-04, NX-09, NX-10 |
| Phase 6 | Dating | NX-12 (geo fix) |
| Phase 7 | Premium Android | NX-13, NX-15, NX-16 |
| Phase 8 | Release | NX-11, NX-14, D-021, G7/G8 |

**Phase 0 deliverables (must exist before any feature code, `AGENTS.md §14`):** `PRODUCTION-AUDIT.md`, `ARCHITECTURE-GAP-ANALYSIS.md`, `IMPLEMENTATION-ROADMAP.md`, `PERFORMANCE-BUDGET.md`, `RELEASE-GATES.md`, `evidence/phase0-baseline.md` — with SHA, commands, raw results, explicit failure list.

### 15.2 Platform scope — `APPROVED` by `[O]-03` (`C-03` closed)

| Source | Text | State |
|---|---|---|
| `[O]-03` (owner, 2026-12-15; `150b52a`) | **Android + iOS, Global — Android ships first** | `APPROVED` — closes `C-03` |
| `00` Program Direction | **Android + iOS** — both in scope; Android ships first | `APPROVED` (consistent with `[O]-03`) |
| `01` §3 | Both platforms are in scope at decision level; deferral of iOS is a recorded decision, never a default | `APPROVED` |
| `RULES.md` §9 | Platform sequencing details — owner decision | `C-03` CLOSED by `[O]-03` |
| `AGENTS.md §0/§14` | Android is the launch platform; iOS builds out of scope until reopened | `PROPOSED` (technical guide — superseded by `[O]-03`) |

| ID | Requirement |
|---|---|
| `BL-REL-001` | **Android + iOS, Global; Android ships first** — owner decision `[O]-03` (`C-03` closed). Both platforms are in scope; an iOS deferral **MUST** be a recorded owner decision, never a default (`01` §3). `PERF-04` / `REL-05`: both platforms measured/tested on devices before a production rollout. |
| `BL-REL-002` | Release proceeds only through G0 → G8; G8 requires D-021 resolved, store listings approved, staged rollout plan, status page, support macros, privacy policy, go/no-go signed, rollback rehearsed. |
| `BL-REL-003` | Launch timeline: Part 15 `T−21 → T+30` with go/no-go (text fetched at `15-LAUNCH-POSTLAUNCH.md`). |
| `BL-REL-004` | **Staged rollout** inside G8: e.g. Play 5% → 25% → 100% with 24 h observation each (Part 13 §10.2); internal testers → limited rollout → monitor crash / API latency / login failure / chat delivery / payment-ledger metrics → raise only if stable; error rate rising → stop rollout and roll back (Upgrade Plan §6.2). |
| `BL-REL-005` | Blue/green deploy (D-016, proposed; Part 09). Not verified as configured. |
| `BL-REL-006` | Every change carries a rollback note; schema/auth/money/infra changes need a written rollback path. Production never runs `down`; roll back code, not applied migrations. |
| `BL-REL-007` | Release record: app version, backend version and schema version recorded together; do not assume a DB migration can be undone by rolling back the app. |
| `BL-REL-008` | Release-blocking defect policy (Part 13 §8): S1 data loss / security breach / payment error / crash on launch / outage → blocks; S2 core journey broken → blocks; S3 ships with owner approval + known-issues note; S4 cosmetic. Triage SLA S1 1 h, S2 4 h, S3 next business day; known-issues list per release. |
| `BL-REL-009` | Hotfix: branch from the production tag → minimal fix + regression test → CI green → same pipeline; evidence per Part 13 §12. Release-candidate SHA is immutable. |

---

## 16. Explicitly excluded from v1.0

| ID | Excluded item | Note |
|---|---|---|
| `BL-OOS-001` | Guide Parts 01, 03–12, 14 text (not fetched) | only digests available → `BL-GAP-001` |
| `BL-OOS-002` | Actual contents of `nexus-production` repository | unreadable → `BL-GAP-018` |
| `BL-OOS-003` | Pricing catalogue of Part 11 beyond D-008/D-009 values | separate baseline |
| `BL-OOS-004` | SLO / alert thresholds of Part 10 | separate baseline |
| `BL-OOS-005` | iOS release *sequencing* (timing of App Store work) | both platforms are in scope (`GOV-01`); sequencing closed by `[O]-03` (Android ships first); iOS release timing not stated → `[GAP]` |
| `BL-OOS-006` | Admin RBAC matrix detail (Part 07 modules) | not built (NX-10) |
| `BL-OOS-007` | Infrastructure sizing, DR topology, backup policy detail | Part 09/10 not fetched |
| `BL-OOS-008` | Analytics event catalogue / KPI definitions (Part 12) | not fetched |
| `BL-OOS-009` | Content policy / CSAM playbooks (Part 08) | not fetched |
| `BL-OOS-010` | Source code itself in this repo (R1 lives on the owner host) | NX-01 |

---

## 17. Change control & re-baseline

> **Program change control also applies** (`RULES.md` §8, `00` "Change control for this program"): a change to any `MUST` line requires owner approval + version bump + changelog; `SHA256SUMS` changes in the same commit as the files it covers; rules are never edited to match an implementation; superseded files are archived, never deleted (`REPO-14`).

### 17.1 Change classes

| Class | Examples | Requirements |
|---|---|---|
| **A — Invariant** | any `BL-INV-*` / `INV-nn` / `S-nn`; a ratified `D-nnn`; §9 data rules; §14 security rules | RFC · owner sign-off · migration plan · `X.Y+1` baseline · §20 re-sign-off |
| **B — Contract** | API surface after NX-08, rate limits, session TTLs, gate definitions, performance budgets, evidence contract fields | RFC · contract-compat check · minor bump · evidence entry |
| **C — Implementation** | internal refactor, test additions, index additions that relax nothing | PR only; cite the touched `BL-*` in the PR body |

### 17.2 Amendment procedure

1. Open an RFC under `docs/production-guide/rfcs/RFC-<NNN>-<slug>.md` quoting the exact `BL-*` / source line and its current text.
2. State the class, impact, migration, rollback.
3. Class A/B: owner + security review recorded in the RFC.
4. Publish `NEXUS-BASELINE-vX.Y+1.md`; mark the superseded line `SUPERSEDED BY …` in the old baseline — never delete it.
5. Update §18 traceability and §19 gap register.
6. Re-run the §12 gates against the new baseline.

### 17.3 Versioning rules

| Change | Version |
|---|---|
| Editorial erratum, no behaviour change | `v1.0.x` |
| Class B change | `v1.1` |
| Class A change | `v2.0` |
| Re-base on a new evidence snapshot | `v1.0` + Revision counter in §20.3 |
| Flipping an `OPEN` value to a ratified value | same version, §20 dated line |

| ID | Rule |
|---|---|
| `BL-CHG-001` | A PR that contradicts a `BL-*` line or a source invariant MUST be rejected even if all tests pass. |
| `BL-CHG-002` | A recorded conflict (C-nn) is not a licence to change either side; it is an owner decision item. |
| `BL-CHG-003` | Evidence files are append-only per release. |

---

## 18. Traceability & verification matrix

### 18.1 Backlog item → requirement → gate → evidence

| Task | Pri | Objective (short) | Hard prerequisites | Primary invariants | Gate | Evidence file |
|---|---|---|---|---|---|---|
| NX-01 | P0 | Source consolidation: commit/push R1 (or `nexus-production`) at a readable SHA, no `.env*` | owner authorization | S-08 | G0 | `evidence/nx-01.md` |
| NX-02 | P0 | F-1 device-auth remediation (proof of possession) | NX-01; owner D-1…D-3 | INV-10, S-03 | G1 | `evidence/nx-02.md` |
| NX-03 | P0 | Ledger review + S-01 enforcement | NX-01; NX-09; D-021 scope | S-01, INV-05/06/07 | G4 | `evidence/nx-03.md` |
| NX-04 | P0 | Store-payments decision D-021 implementation | owner decision | D-021, C-6 | G4/G8 | `evidence/nx-04.md` |
| NX-05 | P0 | Secret closure + rotation + boot fail | NX-01; owner window | S-07 | G0/G1 | `evidence/nx-05.md` |
| NX-06 | P1 | Phase 0 baseline audit | NX-01 | S-08 | G0 | `evidence/phase0-baseline.md` |
| NX-07 | P1 | Session hardening (15 min EdDSA, rotating refresh, revocation, 30 d / 24 h) | NX-02 | S-03, INV-10, D-019 | G1 | `evidence/nx-07.md` |
| NX-08 | P1 | API contract decision (REST vs GraphQL BFF) | NX-01; owner C-1/C-2 | S-04, D-003 | G2 | `evidence/nx-08.md` |
| NX-09 | P1 | Migration governance (track 012–017, reconcile 001/009, one runner) | NX-01 | S-06 | G0 | `evidence/nx-09.md` |
| NX-10 | P1 | Super Dashboard (Flutter Web, RBAC, audit) | NX-06, NX-08 | S-05, D-022 | G3 / G5 | `evidence/nx-10.md` |
| NX-11 | P1 | CI for the real repository (per-SHA run, delete root `ci.yml`) | NX-01; NX-05; NX-09 | S-08 | G0 | `evidence/nx-11.md` |
| NX-12 | P1 | Privacy fixes (email hash, remove geo, EXIF, analytics <20) | NX-06 | S-02, INV-08 | G2 / G6 | `evidence/nx-12.md` |
| NX-13 | P2 | Flutter completion (secure storage, offline, FCM, ARB, allowBackup, paywall) | NX-02, NX-04 | D-013, Part 06 | G3 | `evidence/nx-13.md` |
| NX-14 | P2 | Operations (rate limits 10/min + 60/h, XFF trust, alerts, backup/DR) | NX-11 | Part 09/10 | G7 | `evidence/nx-14.md` |
| NX-15 | P2 | Media pipeline (presign → R2 → re-encode/scan → thumbnails) | NX-12 | S-02 | G7 | `evidence/nx-15.md` |
| NX-16 | P3 | Performance budgets measured on a named device/dataset | NX-06 | §13 | G7 | `evidence/nx-16.md` |

### 18.2 Requirement → verification map (minimum tests)

| Requirement | Minimum verification | Gate |
|---|---|---|
| `BL-IDN-001`…`006` (F-1) | `phone`+`device_id` alone → 401; correct proof → 200; stale/replayed nonce → 401; rebind → old device 401; `-count=50` race | G1 |
| `BL-IDN-010`…`013` (recovery) | register → 202 → recover → confirm → rebind → new device 200 / old device 202 (already `RV`, 7/7) | G1 |
| `BL-IDN-020`…`023` (sessions) | reuse burns family; logout 401s refresh; second rebind inside 30 d rejected; cancel inside 24 h works; concurrency | G1 |
| `BL-IDN-031` (custom ID) | 4–16 chars, lowercase alnum, reserved rejected, Unicode lookalikes rejected; duplicate under concurrency → exactly one success + `register.id_taken` | G1 |
| `BL-PRV-001` | `grep -ri 'latitude\|longitude\|geography(' backend` → 0; no map SDK in `pubspec.yaml` | G6 |
| `BL-PRV-002` | recovery works via `email_hash`; plaintext column gone | G2 |
| `BL-PRV-003` | EXIF-strip fixture test; wrong MIME / oversized rejected | G2 |
| `BL-MNY-001`…`007` | `TestBoostDoubleSpend -count=50`; `sum(postings)=0` query returns 0 rows; negative insert rejected; idempotency replay returns same entry; pricing 0.4/0.8/1.5 → 4/8/15; 0/3/5/100 rejected; dev endpoint 404 in prod | G4 |
| `BL-MNY-020`…`024` | replay of purchase token; refund notification; signature failure → no credit | G4/G8 |
| `BL-DB-001`…`005`, `023`, `024` | fresh DB 001 → latest applies clean once; re-run no-op; 017 only after NX-03; version table dump | G0 |
| `BL-API-010`…`016` | schema diff test; persisted-query validation; complexity limit; error-code coverage; cursor round-trip/tamper; 429 at threshold; IDOR table test | G2 |
| `BL-BLD-020`…`024` | CI run URL for a SHA; failing test fails the run; fresh-migrate job; no secrets in logs | G0 |
| `BL-CLI-001`…`007` | device journey: login persists across restart; offline retry 0 duplicates; strings localized; `allowBackup=false` in manifest; golden in CI only | G3 |
| `BL-PERF-001`…`015` | k6 profile + device trace per §13; weak-network runs | G7 |

### 18.3 Verification matrix status

| ID | Rule |
|---|---|
| `BL-QA-020` | Every `BL-*` line in §§4–14 MUST appear in this matrix before the baseline is ratified; an unmapped requirement is a `GAP`. |
| `BL-QA-021` | Evidence files are the only admissible proof; this matrix lists the minimum, not the limit. |

---

## 19. Gap register & open items

### 19.1 Recorded conflicts C-1…C-15 (state — do not silently resolve)

| ID | Conflict | Sources | Type | Owner action |
|---|---|---|---|---|
| C-1 | REST-only API vs GraphQL BFF | R1 `server.go:102–173` (78 REST routes) vs D-003 / Part 05 / `AGENTS.md §4` | Owner decision (normative text is explicit: GraphQL) | NX-08 |
| C-2 | Single `cmd/api` vs bff/social/dating/worker | `backend/cmd` vs Part 01/04 | Owner decision (follows C-1) | NX-08 |
| C-3 | 24 h access / 30 d non-rotating refresh | `jwt.go:16–18`, `auth.go:354` vs D-019 / Part 08 §3.1 / `AGENTS.md §9` | Fix forward | NX-07 |
| C-4 | No ARB localization | `mobile/lib` vs D-013 | Fix forward | NX-13 |
| C-5 | Plaintext email + unique `lower(email)` | `016:4–7` vs S-02 | **Security fix** | NX-12 |
| C-6 | Stripe + coins purchase UI in-app | `payments.go`, `subscriptions.go`, `paywall.dart` vs D-014 + open D-021 | **Owner decision** | NX-04 |
| C-7 | `cmd/migrate` has no `version/up/down` | `cmd/migrate/main.go` vs `AGENTS.md §6.3` | Doc drift | NX-09 |
| C-8 | Unprefixed env names | `.env.example` vs `AGENTS.md §9` `NEXUS_` | Doc drift | NX-05 |
| C-9 | Go 1.26, Flutter ≥3.5 | `go.mod:3`, `pubspec.yaml:22` vs `AGENTS.md §6` (Go 1.27.x, Flutter 3.47) | Environment drift | — |
| C-10 | Dashboard absent | R1 tree vs D-022 | Gap | NX-10 |
| C-11 | No `ops` schema | `migrations/` vs D-002 / Part 03 | Gap | NX-09/NX-03 |
| C-12 | Duplicate `ci.yml` at root | root `ci.yml` + `.github/workflows/ci.yml` | Cleanup | NX-11 |
| C-13 | No secure storage / offline / FCM | `pubspec.yaml` vs Part 06 | Gap | NX-13 |
| C-14 | Caddy instead of Nginx | `deploy/Caddyfile`, `docker-compose.prod.yml` vs Part 09 | Gap or amendment | NX-14 |
| C-15 | Geo coordinates stored | `002_dating.sql` (`geography(Point,4326)`) vs INV-08 / S-02 | **Security/privacy fix** | NX-12 |

### 19.2 Open decisions (owner)

| ID | Decision | State | Impact |
|---|---|---|---|
| RD-021 (`[O]-06`) | Store payments (Google Play Billing / Apple 3.1.1) vs in-app Stripe/coins | **OPEN** | Blocks G8 and store builds; C-6 live in-app; **no store submission until closed** |
| D-1…D-3 | F-1 design options (A/B/C; **A2 recommended**) | **OPEN** | Shapes NX-02 and the rotation blast-radius note |
| C-1 / C-2 | API contract (REST vs GraphQL BFF) | **OPEN** in the bundle; `AGENTS.md §4` says GraphQL only | Blocks NX-08, NX-10, NX-13 refactors |
| C-14 | Keep Caddy or move to Nginx | **OPEN** | NX-14 |
| C-01 | Stack selection | **CLOSED** by `[O]-01` (`APPROVED`; §8.1) | — |
| C-03 | Platform sequencing | **CLOSED** by `[O]-03` (`APPROVED`; §15.2 — Android + iOS, Global, Android ships first) | — |
| C-04 / O-14 | Numeric performance targets (conflicting sets) + RTO/RPO | **OPEN** (`RULES.md` §9; `PERF-02`) | §13 numbers `PROPOSED`; no gate may use them until ratified |
| O-6 | Gate names and numeric thresholds | **PENDING** (`00`) | §12.1 `G0–G8` labels `PROPOSED` |

### 19.3 Gap register

| ID | Gap | Impact | Next step |
|---|---|---|---|
| `BL-GAP-001` | Guide Parts 01, 03–12, 14 were **not fetched** (AGENTS.md, 00-INDEX, 02, 13, 15, Upgrade Plan were — §1.3 Tier B) | Those parts are only known through digests | Fetch from `Nexus-Platform-9a304783` @ `691f456` before ratification |
| `BL-GAP-002` | D-021 open | G8 blocked; store builds blocked | Owner decision (NX-04) |
| `BL-GAP-003` | C-1/C-2 — bundle calls it an owner decision; `AGENTS.md §4` is explicit (GraphQL) | API, dashboard, mobile refactor blocked | Owner confirmation (NX-08) |
| `BL-GAP-004` | F-1 design undecided (D-1…D-3) | Account takeover remains live | Owner decision (NX-02) |
| `BL-GAP-005` | **No CI run for any current SHA** | S-08, G0 unprovable | NX-11 |
| `BL-GAP-006` | Only the 7 auth tests have been executed; 51 of 54 matrix rows are not `RV` | G1–G8 unprovable | NX-06 Phase 0 baseline |
| `BL-GAP-007` | Performance targets in §13 are `PROPOSED` values (`C-04` / `O-14` OPEN — conflicting numeric sets); **no measurement exists** on this tree — every metric `UNMEASURED` | §13 cannot be reported as met; no budget can be used as a gate target until the owner ratifies the numbers | Owner closes `C-04`; NX-16 on named physical devices, both platforms (`PERF-04`) |
| `BL-GAP-008` | **RESOLVED in Rev 5** — owner decision `[O]-03`: Android + iOS, Global, Android ships first (`C-03` closed) | — | — |
| `BL-GAP-009` | **RESOLVED in Rev 5** — the owner corpus (Identity v1.2 / Detailed Technical Summary) is the identity authority (§4.1); `AGENTS.md §1/§9` identity rules are superseded. Corpus verbatim text not readable in the sandbox → `[GAP]` for exact quotes only | §4.1 wording from the 2026-12-15 owner summary | Owner uploads `IDENTITY-DESIGN-GUIDE-v1.2.md` |
| `BL-GAP-010` | Applied migration state **unknown** on any shared DB | Migration safety | NX-09 with owner DB access |
| `BL-GAP-011` | Rotations C-01 JWT, C-02 payment, C-03/C-04 DB open; PAT revoked but present in `.git/config`; NexusHub repo state unknown | Credential exposure | NX-05, owner window |
| `BL-GAP-012` | `ops` schema absent → no `ops.remote_config` (INV-11) | Dating limits not remote-configurable | NX-09/NX-03 |
| `BL-GAP-013` | No admin API/dashboard (S-05) | Admin writes cannot be audited | NX-10 |
| `BL-GAP-014` | **`nexus-production` repository is not readable** — 404 public, not in the connected GitHub account | Cannot verify its contents, branches, CI or that it matches this baseline | Owner: make it readable / grant access, or run NX-01 + NX-06 against it |
| `BL-GAP-015` | `cmd/seed`, `cmd/vouchers` absent (Part 02/05 drift) | Seed and voucher flows undefined | Backlog post-NX-06 |
| `BL-GAP-016` | Groups / events / referrals absent (INV-09) | G5 cannot pass | Backlog post-NX-06 |
| `BL-GAP-017` | `docs/production-guide/evidence/` absent in R2; historical gate claims (READINESS.md) not re-verified | Historical claims not admissible | NX-06 |
| `BL-GAP-018` | **Hash drift S2 vs manifest:** public specs repo @ `691f456` holds older AGENTS.md (`88d62b4aa375…`), 02-DEVELOPMENT (`4ea87011b732…`), 13-QA (`d41aebcce792…`) than the 2026-12-09 worktree manifest (`950016dfd910…`, `4d959a6279e8…`, `cdae8b83a9a1…`) | The later worktree edits are not attachable; baseline uses the public text | Owner to commit the worktree versions into the specs repo |
| `BL-GAP-019` | Part 13 §4 still says dashboard tests use **Playwright**; D-022 / `AGENTS.md §6.5` supersede it (Flutter widget + `integration_test` on Chrome) | Doc drift in an approved part | Amend Part 13 §4 |
| `BL-GAP-020` | **CLOSED in Rev 5** — `SEC-02` vs email/OTP recovery resolved by the owner corpus + `[O]-08`: no OTP/SMS at all; R1 path removed | — | — |
| `BL-GAP-021` | **"NEXUS baseline v2.0"** is precedence layer 3 (`RULES.md` §3, `00`) but no current file carries that name in the repo listing (v2.0 Rev A…Rev C.5 archived under `Baseline/[H]/`; root `NEXUS-BASELINE-v2.0.md` deleted in `244d9a2`) | Layer-3 authority unresolved | Owner names the file, or the layer is empty (`[GAP]`) |
| `BL-GAP-022` | **Program documentation discrepancy:** `00` states five precedence layers (no technical-guide layer); `RULES.md` §3 states six | Which precedence text controls | File a program defect (`00` "Change control": contradiction fixed in the index first) |

### 19.4 What the baseline explicitly does **not** claim

- It does not claim any gate is passed, or that the build compiles or any test other than the 7 auth tests passes.
- It does not claim anything about the contents of `nexus-production` (unreadable).
- It does not claim the REST API is the target contract.
- It does not claim any performance number is met — all §13 metrics are `UNMEASURED`.
- It does not claim any platform sequencing beyond "Android ships first" — `[O]-03` closes `C-03` — and it does not claim any §13 number is `APPROVED` (`C-04` / `O-14` OPEN).
- It is not authority above the program rules; where it differs from `RULES.md` + `00`–`06`, the program rules win.

---

## 20. Ratification, revision log & provenance

### 20.1 Status of each block

| Block | State | Blocker |
|---|---|---|
| §1–§3 (declaration, invariants) | `PROPOSED` — owner decisions `[O]-01`…`[O]-08` recorded (§3.5) | `BL-GAP-014`, `021` (readability, layer-3 file); `[O]-07` text |
| §4–§10 (identity, privacy, money, domains, data, API) | §4 `APPROVED` by owner corpus + `[O]-08`; §8.1 `APPROVED` by `[O]-01`; other blocks `PROPOSED` | `BL-GAP-004`, `003`, `010`, `014`; verbatim corpus text `[GAP]` |
| §11–§12, §15 (build, gates, release) | §15.2 `APPROVED` by `[O]-03`; gate names `PENDING` (`O-6`) | `BL-GAP-005` |
| §13 (performance) | `PROPOSED` — values `C-04` / `O-14` OPEN; measurement `UNMEASURED` | `BL-GAP-007` |
| §14 (security) | `PROPOSED`; attestation `APPROVED` by `[O]-04` | `BL-GAP-002`, `011` as accepted exceptions; App Attest `[Q]` |

### 20.2 Sign-off block

| Role | Name | Decision | Date |
|---|---|---|---|
| Platform / Engineering lead | | ☐ approve ☐ approve with gaps ☐ reject | |
| Security owner | | ☐ approve ☐ approve with gaps ☐ reject | |
| Product owner | | ☐ approve ☐ approve with gaps ☐ reject | |
| QA / Release owner | | ☐ approve ☐ approve with gaps ☐ reject | |

### 20.3 Revision log

| Version | Rev | Date | Author | Change |
|---|---|---|---|---|
| v1.0 | 1 | 2026-12-14 | Engineering | Initial freeze — built from the Identity System v1.2/v1.3 summary + Part 02 only (superseded). |
| v1.0 | 2 | 2026-12-15 | Engineering | Re-based on the 2026-12-09 handoff bundle (18 docs). |
| v1.0 | 3 | 2026-12-15 | Engineering | **Bound to target repo `NexusAppBuilder/nexus-production` (not readable → `BL-GAP-014`).** Attached the authoritative spec texts from `NexusAppBuilder/Nexus-Platform-9a304783` @ `691f456`: `AGENTS.md` (normative — precedence, invariants, layout, commands, security, DoD, gates, budgets), `13-QA-RELEASE-GATES.md` (G0–G8 exit criteria, test/load/security matrices, evidence templates), `Nexus Production Upgrade Plan` (Phases 0–8, performance budget §4.2), `00-INDEX`, `02-DEVELOPMENT`, `15-LAUNCH`. §13 performance targets now **frozen values** (previously `OPEN`); §12 gates now have exit criteria and approvers; §4/§11/§14 rewritten to AGENTS.md wording (EdDSA 15-min access, opaque rotating 30-day refresh, no guest, custom ID, NEXUS_ secrets, prohibited actions). Real spec supersessions recorded (D-022 Flutter Web / no npm-Playwright; Android-only; no Firebase; prototype = UX only). New gaps: `BL-GAP-014`…`019`. |
| v1.0 | 4 | 2026-12-15 | Engineering | **Aligned to the NEXUS program rules** (`rules/RULES.md` v0.2 + `00`–`06`, all `PROPOSED`, SHA-256 verified 8/8). §2.1 replaced by the six-layer precedence; canonical claim states + aliases added (§0.4.1); stack §8.1 → `PROPOSED` `C-01 OPEN`; gates §12.1 → `PROPOSED`, names `PENDING` `O-6`; performance §13 → `PROPOSED` `C-04 OPEN`, `BL-PERF-016`; platform §15.2 corrected — Android + iOS in scope, Android ships first, `C-03 OPEN`; identity §4.1 → `PROPOSED` (owner corpus outranks `AGENTS.md`, `BL-GAP-009`), `BL-IDN-033`; `BL-REPO-002` → `GOV-08`; `BL-REPO-005`; `BL-CHG-014`…`020`; gaps `BL-GAP-020`…`022`; evidence template gains `Migration version` + `Known issues` (`REL-13`); Appendix A checklist + glossary updated; all `FROZEN` statuses replaced. |
| v1.0 | 5 | 2026-12-15 | Engineering | **Owner decisions applied.** `[O]-01`…`[O]-07` (`150b52a`, tag `v2.0-revB-partial`) and `[O]-08` (OTP/SMS excluded entirely): owner-stated precedence (owner decision > owner corpus > program rules 00–06 `PROPOSED` > R2 proposals > code) replaces the six-layer form (§2.1); §3.5 owner decision register; §4 identity rewritten from the owner corpus (Google/Apple/Guest, no phone column, no OTP/SMS, QR transfer 120 s, delete cooldown 30 d, logout = session only, refresh TTL `PENDING` `O-13`), `BL-IDN-010` REMOVED, `BL-IDN-011` rewritten, `BL-IDN-034`…`039` added; `C-01` closed (`[O]-01`, §8.1 `APPROVED`), `C-03` closed (`[O]-03`, §15.2), `C-06` closed (`[O]-04`, risk signal, App Attest `[Q]`); `BL-GAP-008`, `009`, `020` RESOLVED; `C-04`/`O-14` noted; §20.1 states updated. |

### 20.4 Provenance hashes (S2 — verified 2026-12-15)

```
AGENTS.md                                        88d62b4aa375…   33,742 B   615 lines
docs/production-guide/00-INDEX.md                 0ab1b4a46e37…   22,345 B
docs/production-guide/02-DEVELOPMENT.md          4ea87011b732…   19,401 B
docs/production-guide/13-QA-RELEASE-GATES.md     d41aebcce792…   28,654 B   471 lines
docs/production-guide/15-LAUNCH-POSTLAUNCH.md    7f3e7a78a77b…   25,195 B
Nexus Production Upgrade Plan — Premium Android  d94756f9ec1c…   27,194 B   749 lines
README.md                                        63b9a3bf5584…       17 B
source: github.com/NexusAppBuilder/Nexus-Platform-9a304783 @ 691f456927 (2026-12-07)
target: github.com/NexusAppBuilder/nexus-production → HTTP 404 (not readable)
```

**Owner decisions read (2026-12-15, owner message):** `[O]-01`…`[O]-07` @ commit `150b52a` (tag `v2.0-revB-partial`); `[O]-08` (provisional ID) — OTP/SMS excluded entirely; owner precedence order: Owner written decision > Owner corpus > R2 technical proposals > code. Commit content not readable from the sandbox.

**Program rules read (2026-12-15; `rules/SHA256SUMS` verified 8/8 OK):**

```
8d131ffb51201ee57cdedccf5f278ac07353f39f889517210b544f25b75ee875  RULES.md
240083cbafe6d10e7910fc791787998494711ecc240f3d5532910b535b844383  00-program-index.md
2422e28c40c61e9140926ad2a028aa36289abe677b0957a23593aaa0ba2241a0  01-project-governance.md
1d35ace377f9356be0a3fb301ee3cf9ea7c9805edddf8c56668ef0b02a82f91b  02-architecture.md
7e9859912ebefcdd789ed6f6c61ce28b1f0b9c338f55fa5f4fa5a81e8ea56d6b  03-performance-engineering.md
5f64341be9f1f65ce11c5e923c046e234d20e648ae743eed9a2b9b96b48870a9  04-security-privacy.md
dbb3f77523db0df74f6d459d256d6775969b630fcd14ff5058109fdba82a7666  05-testing-release.md
d99e8051d5fd1b23ae0278585755debe80f874ee62f10a5934181bac42f53579  06-repository-protection.md
```

---

## Appendix A — Baseline conformance checklist (paste into a PR)

```markdown
### Baseline conformance — NEXUS-BASELINE-v1.0 (Rev 4) · repo NexusAppBuilder/nexus-production
- [ ] No INV-01…INV-12 or S-01…S-08 contradicted (cite BL-INV-xx)
- [ ] No ratified decision altered (D-001…D-023); D-021 respected (no new IAP UI / store build)
- [ ] Conflict C-nn touched → reported, not silently resolved
- [ ] Identity per owner corpus — Google / Apple / Guest only (Android: Google + Guest; iOS: Google + Apple + Guest); custom ID rules held; one active device; migration 1×/30 d + 24 h cancel
- [ ] No OTP/SMS anywhere — no OTP or SMS authentication path, no email-OTP fallback, no phone column, `/auth/otp/*` → 404 (`[O]-08`, `SEC-02`)
- [ ] No secret, DSN, token, PII in diff/logs/evidence; secrets fail boot, no defaults
- [ ] No geo column / lat / lng / GPS permission / map SDK (INV-08, S-02)
- [ ] Email hashed only; no phone column, no phone numbers (S-02)
- [ ] Ledger writes go through the posting function only; idempotency key on money mutations (S-01)
- [ ] Migration forward-only, tracked, numbered; 017 untouched unless NX-03 approved; fresh-migrate output attached
- [ ] GraphQL-only public surface; cursor pagination (created_at,id); no new REST endpoint (auth/media/health only)
- [ ] Generated code committed; check-generated.sh no diff
- [ ] Tests at required level executed; evidence/<item>.md filled with SHA + CI run ID
- [ ] No "done" claim without SHA + CI run; no gate claim without evidence file
- [ ] Performance-sensitive path: budget check per §13 (values `PROPOSED` — `C-04 OPEN`; the measurement obligation `PERF-01`/`PERF-15` applies)
- [ ] Rollback note for schema / infra / money / auth
- [ ] Every claim carries a canonical state (`APPROVED`/`PROPOSED`/`PENDING`/`OPEN`/`[GAP]`/`[H]`); no `PROPOSED` item implemented without a flag (`GOV-04`, `GOV-10`)
- [ ] Commit / PR cites the rule (01–06) that governs each change (`GOV-08`) in the `RULES.md` §7 format
- [ ] Both platforms are in scope; Android ships first; no iOS deferral assumed (`GOV-01`, `[O]-03`)
```

## Appendix B — Evidence file template

```markdown
# evidence/<item-id>.md
- Item / PR:
- Commit SHA:
- CI run:
- Migration version:
- Commands + result:
- Tests added:
- Known issues:
- Manual verification:
- Rollback note:
- Docs updated:
- Approver / date:
```
Naming: `evidence/nx-01.md` … `evidence/nx-16.md`, `evidence/phase0-baseline.md`, and `docs/production-guide/evidence/G0.md … G8.md` for gates.

## Appendix C — Glossary

| Term | Meaning |
|---|---|
| TARGET | `NexusAppBuilder/nexus-production` — the production repository this baseline governs (unreadable as of 2026-12-15) |
| R1 / R2 / R3 | Implementation repo / specs repo / reports + context package repo |
| INV-nn / S-nn | Product invariant / system invariant (`AGENTS.md §3`) |
| D-nnn | Decision register entry (`00-INDEX.md §4`) |
| C-nn | Recorded conflict (state — not to be silently resolved) |
| NX-nn | Backlog item with 10-field contract (Objective … Stop) |
| G0–G8 | Release gates (Part 13) — canonical; the upgrade plan's G1–G9 checklist is not a second gate system |
| Phase 0–8 | Upgrade program phases (Phase 0 = baseline audit) |
| RV / IS / P / U / M / V | Verification status legend (§0.4) |
| `UNMEASURED` | Target exists, no measurement recorded (measurement code, not a claim state) |
| Canonical states | `APPROVED` · `PROPOSED` · `PENDING` · `OPEN` · `[GAP]` · `[H]` — `RULES.md` §4; display aliases `[O]` `[Q]` `[P]` (§0.4.1) |
| `[O]-nn` | Owner decisions 2026-12-15 (`[O]-01`…`[O]-07` @ `150b52a`; `[O]-08` = OTP/SMS excluded) — §3.5 |
| F-1 | Device-auth flaw: login by `device_id` alone |
| RD-021 | Open store-payments decision that blocks G8 |
| `BLOCKED: source not accessible at a stable SHA` | Required exact answer when the repo cannot be read at a named commit |
| Baseline | This document — as-is state + contracts + evidence rules; subordinate to the program rules; every claim carries a canonical state |

---

**Next:** Owner (1) uploads the owner corpus text (Identity v1.2 …) so §4 can be quoted verbatim; (2) answers `[O]-07` (read from `150b52a`), `O-13` (refresh TTL), the App Attest provider `[Q]`, `C-04`/`O-14`, `O-6`, `O-9`, `O-11`, `O-12`/`O-5`, `O-15`, `D-09`/`D-11`, `O-4`, `RD-021`; (3) decides whether 00–06 are ratified and whether `00`/`RULES.md` §3 are rewritten to the owner order (`BL-GAP-022`); (4) names the layer-3 file (`BL-GAP-021`); (5) commits this Rev 5. Then **Phase 0 (NX-01, NX-06)** deliverables → G0.
