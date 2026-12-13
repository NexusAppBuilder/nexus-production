# G0 evidence contract

- **Date:** 2026-12-13 (Asia/Yangon)
- **Status:** introduced by PR1 (`docs/g0-evidence-contract`); updated by PR2-R
  to record stage 2; updated by D-1C to add the D-1/D-1A supply-chain record.
  G0 remains **PARTIALLY VERIFIED — OPEN**.
- **Purpose:** fix the rules under which G0 evidence is produced and accepted, so that
  no stage's evidence is substituted for another's and no claim outruns its SHA.

This directory holds G0 records. Gate definitions and the evidence format live in
`docs/audit/NEXUS-PRODUCTION-RELEASE-GATES.md`; this contract adds the operating rules
specific to G0.

## 1. Gate evidence format

Every G0 record must contain the seven items required by
`NEXUS-PRODUCTION-RELEASE-GATES.md` §2:

1. Candidate SHA and remote URL (no credentials).
2. CI run URL/ID and job timings for that SHA.
3. Commands executed and raw output (secrets masked).
4. Test counts and pass/fail totals.
5. Per-platform results, never merged.
6. Rollback note for schema/auth/money/infra changes.
7. Approver name and date.

A record that omits any item is a baseline, not a gate record.

## 2. SHA model and per-SHA rules

- **SHA-A (frozen baseline):** `1c374861a4e94a0ba336f5526cc708ae30ace74b` — baseline
  evidence for criteria A1–A6 only.
- **Stage SHAs:** each PR in the sequence below has its own merge SHA. There is no
  single "SHA-B". Artifact, staging config, and drill evidence each cite the merge SHA
  of the PR that produced them.
- **Per-SHA CI:** every code or infrastructure merge SHA needs its own green CI run.
  A run is never cited for a different SHA, and a later SHA's run never replaces an
  earlier one.
- **Deployment source:** deployments use the pushed SHA and its built artifact only.
  A dirty working tree is never deployed.
- **History safety:** SHA-A is never amended, rebased, or reset.

## 3. Stage mapping (R-01)

| Stage | Package | Merge SHA | CI run | Output | Status |
|---|---|---|---|---|---|
| 1 | PR1 — `docs/g0-evidence-contract` | recorded in PR5 | recorded in PR5 | this contract, `sha-a-baseline.md`, `toolchain.md` | landed by this PR |
| 2 | PR2 — `build/g0-deployable-artifact` | `d81665179518f382dc70f7291ca1bb953dfd81a0` | `49096007944` | artifact digest + build provenance (double build) | CI-verified complete; see `stage-2-pr2-artifact.md` |
| 3 | PR3 — `infra/g0-staging-environment` | pending | pending | staging config, access policy, isolation tests | not started |
| 4 | PR4 — `ops/g0-backup-restore-drill` | pending | pending | drill evidence, RPO/RTO measurements, D-025 | not started |
| 5 | PR5 — `docs/g0-evidence-consolidation` | pending | pending | final evidence index and gate mapping | not started |

The D-1/D-1A supply-chain package is outside the R-01 sequence and landed
separately:

| Package | Merge SHA | CI run | Output | Status |
|---|---|---|---|---|
| D-1/D-1A — `ci/g0-supply-chain` (PR #1; OSV replacement via PR #2) | `f26a5e9859f5fc8a46a538315c29e8b3b7ea5228` | `49111032558` | `d1-supply-chain-evidence.md`, `artifacts/`, updated `toolchain.md` | landed; evidence recorded; does not close G0 |

PR1's own merge SHA and CI run are recorded in PR5, because a commit cannot contain its
own hash. To read the current state, use `git log --oneline -5` rather than trusting a
"current HEAD" claim in any document.

## 4. Evidence rules

- Record raw output, not summaries; mask secrets, DSNs, and tokens. Never record a
  credential value.
- Test counts are re-measured or carried with their source named. Carried numbers are
  labelled as carried.
- Platform results stay separate (backend vs. mobile); never merge them into one total.
- Operations evidence (backup artifact, restore logs, row counts, isolation tests) is
  distinct from CI. A green CI run demonstrates the repository state, not an executed
  drill; the two are cited side by side, never as substitutes.
- `review/` is never committed. Untracked or modified paths outside an approved scope
  are never staged silently.
- **Tracking note (PR2):** `deploy/build/README.md` required `git add -f` because the
  repository `.gitignore` ignores `build/`. `.gitignore` was not modified, so future
  files under `deploy/build/` will not be tracked automatically. PR5 records this
  caveat; any new file there needs the same approved force-add.

## 5. Working-tree drift register (as of PR2-R)

The working tree is dirty relative to SHA-A. These 11 paths pre-date PR1 or were
added before PR2-R; none is included in an approved PR, and all are left untouched:

| # | Status | Path | Disposition |
|---|---|---|---|
| 1 | deleted | `docs/ATTACHMENTS/00-INDEX.md` | pre-existing; outside G0 scope |
| 2 | deleted | `docs/ATTACHMENTS/16-PERPLEXITY-GUIDE.md` | pre-existing; outside G0 scope |
| 3 | deleted | `docs/ATTACHMENTS/AGENTS.md` | pre-existing; outside G0 scope |
| 4 | deleted | `docs/ATTACHMENTS/Nexus Production Upgrade Plan — Premium Android.md` | pre-existing; outside G0 scope |
| 5 | modified | `docs/README.md` | pre-existing; outside G0 scope |
| 6 | untracked | `NEXUS-Production-Upgrade-Plan-Complete-Both-Global.md` | pre-existing; outside G0 scope |
| 7 | untracked | `docs/decisions/Global Quality အတွက် Android + iOS ဆုံးဖြတ်ချက်.zip` | owner input; disposition pending |
| 8 | untracked | `docs/decisions/writing-block.md` | owner input; disposition pending — do not edit, move, delete, or commit until the owner assigns a scope |
| 9 | untracked | `review/` | never committed |
| 10 | untracked | `docs/decisions/G0-Workstream-ReviewPlan.md` | owner input (G0 review plan); disposition pending — do not edit, move, delete, or commit until scoped |
| 11 | untracked | `docs/decisions/NEXUS — PR2-Final-Verification-Record.md` | owner input (PR2 sign-off record); disposition pending — do not edit, move, delete, or commit until scoped |

## 6. Approval record

| Decision | Approval | Date |
|---|---|---|
| Evidence-contract work package (PR1) | "APPROVE PR1 — write evidence/g0 contract files and commit/push" | 2026-12-13 |
| Deployable-artifact package (PR2) | "APPROVE PR2 — `build/g0-deployable-artifact`" | pending confirmation; recorded in PR5 |
| PR2 CI-VERIFIED COMPLETE sign-off | owner declaration after run `49096007944` | 2026-12-13 |
| PR2 stage-evidence record (PR2-R) | "APPROVE PR2-R" | 2026-12-13 |
| D-1 — pins, gitleaks checksum/report, govulncheck pin | "APPROVE D-1 — ci/g0-supply-chain" | 2026-12-13 02:34 (owner-supplied) |
| D-1A — OSV-Scanner replacement for GHAS dependency review | owner decision line | **not recorded** — the owner has not supplied the decision date/time; do not infer |
| D-1A landing method B | "APPROVE D-1A LANDING METHOD B" | 2026-12-13 03:17 (owner-supplied) |
| D-1B — PR #1 landing to `main` | "APPROVE D-1B — PR #1 landing to main" | 2026-12-13 04:33 (owner-supplied) |
| D-1C — D-1/D-1A evidence package | "APPROVE D-1C — D-1/D-1A Final Evidence Package" | 2026-12-13 05:02 (owner-supplied) |
| G0 RPO/RTO (24 h / 8 h) | owner approval line; recorded as D-025, to be committed in PR4 | **pending** — given in an earlier message; the owner has not confirmed the actual approval date. Do not record a date until the owner supplies it |

## 7. Limits

- This contract does not close G0. Stage 2 evidence is in
  `stage-2-pr2-artifact.md`; D-1/D-1A supply-chain evidence is in
  `d1-supply-chain-evidence.md` and does not close A5 (service images remain
  tag-referenced) or R-02. B (staging) and C (backup/restore) evidence does not
  exist yet, and A4/A5 remain partial.
- No production or staging system is accessed by these records.
- G7 remains BLOCKED.
