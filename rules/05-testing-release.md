# 05 — Testing & Release

**Rule ID:** `REL` · **Version:** 0.1 · **Status:** `APPROVED` · **Owner:** KOMAW / Owner · **Ratified on:** 2026-12-15 · **Accountable roles:** engineering lead + release manager

---

## 1. Purpose

Prove that NEXUS meets Global Grade with evidence, and release it through staged production so that any defect affects the smallest possible population.

## 2. Scope

Test strategy (unit, integration, end-to-end), both platforms, functional regression, performance and security testing (as executed here, defined by rules 03 and 04), reliability and recovery, CI quality gates, build verification, release readiness, staging→beta→production, monitoring, rollback, incident handling, and evidence-based approval.

## 3. Program Alignment

| Program item | How this rule serves it |
|---|---|
| Performance First | Performance tests are release gates, not reports |
| Android + iOS | A release is not ready until both platforms are tested on devices |
| Global Grade | "Ready" means evidence exists, is reproducible, and is reviewed |
| Staged Production | Rollout expands by measured health, not by calendar |
| Feature preservation | Regression suites encode approved behavior, so it cannot disappear silently |

## 4. Core Principles

1. **Evidence or it did not happen.** A link, a command, or a device record.
2. **Test the contract, not the mock.** Integration tests run against real database, cache and message paths.
3. **Reproduce before fixing.** A bug without a failing test is not understood.
4. **Small blast radius.** Every release is reversible within a defined window.
5. **Determinism.** Flaky tests are defects and are quarantined with an owner and an expiry date.
6. **Gates are binary.** Missing evidence = gate open = no release.

## 5. Mandatory Rules

| ID | Rule |
|---|---|
| `REL-01` | Every behavior that is `APPROVED` **MUST** have an automated test at the lowest level that can detect its regression. |
| `REL-02` | Integration tests **MUST** run against real PostgreSQL, cache and realtime paths in CI, on a fresh database with all migrations applied. |
| `REL-03` | Migrations **MUST** be verified on a fresh database in CI, forward-only, expand→migrate→contract. |
| `REL-04` | End-to-end journeys **MUST** cover the approved critical flows: sign-in/resume, create post with media, chat send and offline queue, discovery, dating gate, premium purchase restore, QR transfer, account deletion. |
| `REL-05` | Both platforms **MUST** be tested on physical low- and mid-range devices before a production rollout; a platform without device evidence is not releasable. |
| `REL-06` | Regression **MUST** run on every change (fast subset) and nightly (full); a red nightly blocks merging until fixed or quarantined with owner + date. |
| `REL-07` | Security tests defined by `SEC-17` and performance checks defined by `PERF-16` **MUST** be part of CI gates. |
| `REL-08` | Reliability **MUST** be tested: dependency failure, network loss, process crash/restart, restore from backup, and rollback. |
| `REL-09` | Every build **MUST** be verifiable: signed correctly, version monotonic, artifact hash recorded, and the deployed binary identified by commit SHA. |
| `REL-10` | Staging **MUST** run the same build and migration set that production will run; no production data in staging. |
| `REL-11` | Release **MUST** follow staging → beta (closed testers) → staged production percentages → full, with a defined observation window between steps. |
| `REL-12` | Every release **MUST** have: rollback target, rollback procedure, and a rehearsed rollback path. |
| `REL-13` | A gate **MUST NOT** close without a gate file containing: candidate SHA, CI run link, migration version, automated evidence, manual device evidence, known issues, approvers. |
| `REL-14` | A `[GAP]` test case **MUST NOT** be invented to close a gate; the gate stays open with the gap stated. |
| `REL-15` | Rollout expansion **MUST** be gated on health signals for the current percentage: crash rate, error rate, latency, and support reports. |
| `REL-16` | Monitoring and alerts **MUST** be live before the first production percentage, including rollback triggers. |
| `REL-17` | Every incident **MUST** produce a regression test that would have caught it. |
| `REL-18` | Release notes and known-issue lists **MUST** exist for every build handed to testers or users. |

## 6. Implementation Guidance

- **Test pyramid:** most coverage at unit level for business rules; integration for data and contracts; a small, stable end-to-end set for journeys that must never break.
- **Gate file per gate**, one markdown file, filled only with links and command outputs. A row without a link is an open row.
- **Device matrix:** at minimum one low-range and one mid-range Android device, plus a current iOS device; record OS version, build, and date.
- **Rollout ladder:** start at a single-digit percentage, observe for a fixed window, then step up; define the halt rule before starting.
- **Rollback:** keep the previous artifact available and switch by pointer, not by rebuild; verify the rollback path in the same release cycle.
- **Flake policy:** a flaky test is quarantined with an owning person and a date, and never survives a release boundary.
- **Evidence register:** one index that links every gate file, so approval history is reconstructable.

## 7. Verification Requirements

| Evidence | Form |
|---|---|
| Unit/integration run | CI link per SHA |
| Fresh-database migration | job output, green |
| End-to-end journeys | pass/fail per journey, per platform |
| Device test record | device, OS, build, tester, date |
| Performance gate | budget table from `PERF-07` |
| Security gate | results from `SEC-17` |
| Reliability tests | failure-injection and restore records |
| Build verification | signing check, version, artifact hash |
| Rollback rehearsal | record of the drill |
| Gate sign-off | names, roles, dates |
| Rollout log | percentage, window, health signals, decision |

## 8. Prohibited Actions

| ID | Prohibited |
|---|---|
| `REL-P1` | Closing a gate with missing or unlinked evidence |
| `REL-P2` | Marking an unmeasured or invented test as PASS |
| `REL-P3` | Releasing without a rollback target |
| `REL-P4` | Jumping from staging to full rollout in one step |
| `REL-P5` | Deploying to production by manual host action outside the approved pipeline |
| `REL-P6` | Disabling or deleting a failing test to make a build green |
| `REL-P7` | Running untested migrations against production |
| `REL-P8` | Releasing an iOS build that shares code but never had device testing |

## 9. Source References

R2 numbered guide part 13 (gate framework and evidence templates), part 09 (pipeline), part 10 (SLO/alert model); `NEXUS-BASELINE-v2.0` Rev A §11 (test baseline: identity tests 1–20 authoritative; 21–35 `[GAP]`); Identity v1.2 §13 (identity test matrix); Abuse & Offline-First (offline and queue tests).

## 10. Approval & Change Control

Thresholds for rollout percentages and observation windows are owner decisions and are recorded in the release plan, not in this rule. Changes to gate structure require a version bump and re-approval of the affected gate files.
