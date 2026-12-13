# G0 stage 1 — frozen baseline SHA-A

- **Record date:** 2026-12-13 (Asia/Yangon)
- **Stage:** 1 of 5 — baseline evidence (PR1)
- **Verdict:** G0 remains **PARTIALLY VERIFIED — OPEN**. Production **NOT
  PRODUCTION-READY**; G7 **BLOCKED**.

## 1. Candidate and repository (A1)

| Field | Value |
|---|---|
| SHA-A | `1c374861a4e94a0ba336f5526cc708ae30ace74b` |
| Branch | `main`; in sync with `origin/main` at record time |
| Remote | `git@github.com:NexusAppBuilder/nexus-production.git` (SSH; no credentials recorded) |
| Code baseline | `79d6808da27e33450274ab20b6ba860f7938ef95`; `git diff --name-only 79d6808..SHA-A` lists only `docs/` and `evidence/` paths |
| Working tree | **dirty** — 9 paths, listed in `README.md` §5; none deployed, none part of PR1 |

Commands (run 2026-12-13):

```
$ git rev-parse HEAD
1c374861a4e94a0ba336f5526cc708ae30ace74b
$ git status -sb
## main...origin/main
$ git log --oneline -5
1c37486 docs: record phase 2 production readiness baseline with verified c337aa9 CI
c337aa9 docs: close D-024 acceptance
dda8a68 docs: record D-024 acceptance sign-off
c2e6c61 docs: align D-024 audit set with committed state and git truth
d23dd8f docs: add D-024 global scope and evidence-based audit set
```

## 2. CI evidence for SHA-A (A2, A3)

| Field | Value |
|---|---|
| Run ID | `49087660843` |
| URL | https://github.com/NexusAppBuilder/nexus-production/actions/runs/49087660843 |
| `headSha` | `1c374861a4e94a0ba336f5526cc708ae30ace74b` — matches SHA-A |
| Event / branch | `push` / `main` |
| Result | `completed` / `success` |
| Jobs | `security` success, `backend` success, `mobile` success (timings: not captured this pass) |

Verification command:

```
$ gh run view 49087660843 --json headSha,headBranch,event,status,conclusion --jq '{headSha, headBranch, event, status, conclusion}'
{"conclusion":"success","event":"push","headBranch":"main","headSha":"1c374861a4e94a0ba336f5526cc708ae30ace74b","status":"completed"}
```

This run is also the secret-scan evidence for SHA-A: the `security` job checks out with
`fetch-depth: 0` and runs gitleaks v8.30.1 over the full history
(`gitleaks git . --redact --verbose --log-opts="--all"`), and completed successfully.
The redacted report has **not** yet been exported as a standalone artifact (F-04); the
binary download has no checksum. Both remain open controls.

## 3. Criterion snapshot

| ID | Status at SHA-A | Note |
|---|---|---|
| A1 | recordable | this record; dirty tree documented and excluded |
| A2 | pass | run `49087660843` maps to SHA-A |
| A3 | pass | all three jobs success |
| A4 | partial | full-history scan clean in CI; standalone redacted report not archived |
| A5 | partial | toolchain recorded in `toolchain.md`; R-02 pinning not done |
| A6 | fail | `02-DEVELOPMENT.md` absent; no waiver; prototype/diff decision outstanding |
| B1–B6 | fail | no staging environment or deployable artifact exists |
| C1–C7 | fail | no backup/restore drill; targets approved (D-025) but unmeasured |

The detailed readiness assessment is `evidence/phase2-readiness-baseline.md` (commit
`1c37486`).

## 4. Rollback note (documentation change)

This record and its siblings are documentation-only additions. Rolling back means a
revert commit that removes `evidence/g0/`; no schema, auth, money, or infrastructure
state is touched. No `reset` or history rewrite is used.

## 5. Approval

| Field | Value |
|---|---|
| Approver | owner |
| Approval line | "APPROVE PR1 — write evidence/g0 contract files and commit/push" |
| Date | 2026-12-13 |

## 6. Limits

- CI timings were not captured; the run result and job conclusions are recorded.
- A2/A3 demonstrate repository state at SHA-A, nothing about runtime behaviour.
- This record does not close G0.
