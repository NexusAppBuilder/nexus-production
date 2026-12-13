# G0 stage 2 — deployable artifact (PR2)

- **Record date:** 2026-12-13 (Asia/Yangon)
- **Stage:** 2 of 5 — PR2 `build/g0-deployable-artifact`
- **Verdict:** PR2 is **CI-VERIFIED COMPLETE** (pushed SHA + green CI + owner
  sign-off). G0 remains **PARTIALLY VERIFIED — OPEN**; production **NOT
  PRODUCTION-READY**; G7 **BLOCKED**.

## 1. Candidate and repository

| Field | Value |
|---|---|
| PR2 merge SHA | `d81665179518f382dc70f7291ca1bb953dfd81a0` |
| Parent | `35be41f3de0e4d80c0b9b14d3695be07cb821282` (PR1) |
| Branch | `main`; pushed to `origin/main` before CI; in sync at record time |
| Remote | `git@github.com:NexusAppBuilder/nexus-production.git` (SSH; no credentials recorded) |
| Files | `backend/Dockerfile`, `backend/.dockerignore`, `deploy/build/README.md`, `.github/workflows/ci.yml` (+199 lines) |
| Working tree | **dirty** — 11 paths, listed in `README.md` §5; none deployed, none part of PR2 |

Commands (run 2026-12-13):

```
$ git log --oneline -3
d816651 build: add G0 deployable backend image with double-build digest gate
35be41f docs: add G0 evidence contract and frozen SHA-A baseline record
1c37486 docs: record phase 2 production readiness baseline with verified c337aa9 CI
$ git show --stat --oneline d816651
 .github/workflows/ci.yml | 61 ++++++++++++++++++++++++++++++
 backend/.dockerignore    |  8 ++++
 backend/Dockerfile       | 33 ++++++++++++++++++++++++
 deploy/build/README.md   | 97 ++++++++++++++++++++++++++++++++++++++++++++++++
 4 files changed, 199 insertions(+)
```

## 2. CI evidence for the PR2 merge SHA (A2, A3)

| Field | Value |
|---|---|
| Run ID | `49096007944` |
| URL | https://github.com/NexusAppBuilder/nexus-production/actions/runs/49096007944 |
| `headSha` | `d81665179518f382dc70f7291ca1bb953dfd81a0` — matches the merge SHA |
| Event / branch | `push` / `main` |
| Result | `completed` / `success` |
| Jobs | `artifact` success, `backend` success, `mobile` success, `security` success |

Verification command and raw output:

```
$ gh run view 49096007944 --json headSha,headBranch,event,status,conclusion,jobs \
    --jq '{headSha,headBranch,event,status,conclusion,jobs:[.jobs[]|{name,conclusion}]}'
{"conclusion":"success","event":"push","headBranch":"main","headSha":"d81665179518f382dc70f7291ca1bb953dfd81a0","jobs":[{"conclusion":"success","name":"artifact"},{"conclusion":"success","name":"mobile"},{"conclusion":"success","name":"backend"},{"conclusion":"success","name":"security"}],"status":"completed"}
```

This run covers `d816651` only. It is not cited for any other SHA, and no other
run is cited for this SHA.

## 3. Commands executed and raw output

### 3.1 Double build (artifact job)

Both builds ran with `--no-cache`, `SOURCE_DATE_EPOCH=0`,
`--provenance=false --sbom=false`, and wrote image IDs to `--iidfile`; the
comparison step fails the job with `::error::` if they differ
(`.github/workflows/ci.yml` `artifact` job).

Raw log lines (timestamps UTC):

```
artifact  Build image (first, no cache)   2026-12-13T10:04:11Z  #15 writing image sha256:97257edf89d2437b13a9b12209dd0cc69b097553ee4e90f11aa76df33bc5c591 done
artifact  Build image (second, no cache)  2026-12-13T10:04:40Z  #14 writing image sha256:97257edf89d2437b13a9b12209dd0cc69b097553ee4e90f11aa76df33bc5c591 done
```

- CI double-build result: **equal** —
  `sha256:97257edf89d2437b13a9b12209dd0cc69b097553ee4e90f11aa76df33bc5c591`
  (equality is the acceptance criterion, and it is within-run equality).
- Local double-build result: **equal** —
  `sha256:a54de697ea18c209639fc2c7b9cc48cfc8756d39e438781408121c2746486691`
  (carried from `deploy/build/README.md` §3; measured 2026-12-13).
- The local and CI IDs differ. Cross-environment bit-identity is **not
  claimed**; the rule is two clean builds on the same host produce the same
  image ID.

### 3.2 Smoke probes (artifact job, PostgreSQL service up)

Command (CI-only credentials masked; values are throwaway CI service values,
never production):

```
docker run -d --name bff --network host \
  -e NEXUS_ENV=test \
  -e NEXUS_DB_DSN='postgres://postgres:***@127.0.0.1:5432/nexus_ci?sslmode=disable' \
  -e NEXUS_JWT_SECRET='***' \
  nexus-bff:build1
# poll /healthz (30 × 2 s); then GET /readyz; then docker logs bff
test "$code" = "200"; test "$ready" = "200"
```

- Step `Smoke probes (Postgres up)` concluded **success**. Because the step's
  own terminal assertions require `healthz=200` and `readyz=200`, both probes
  returned 200. The literal values were written only to
  `$GITHUB_STEP_SUMMARY` (not the log stream); the assertion exit status is the
  logged evidence.
- Local negative control (carried from `deploy/build/README.md` §4, measured
  2026-12-13): with Postgres up `healthz` 200 and `readyz` 200; after stopping
  Postgres, `healthz` 200 and `readyz` 503.

### 3.3 Secret scan (security job)

```
$ gitleaks git . --redact --verbose --log-opts="--all"
13 commits scanned.
scanned ~1217735 bytes (1.22 MB) in 319ms
no leaks found
```

Full-history scan (`fetch-depth: 0`) with gitleaks v8.30.1, completed
successfully. The redacted report is not exported as a standalone artifact
(F-04 remains open), and the binary download has no checksum.

## 4. Test counts and pass/fail totals

| Job | Checks | Result |
|---|---|---|
| backend | gofmt, `go vet`, staticcheck 2026.2.2, govulncheck (`No vulnerabilities found.`), migrate up + no-op re-run + checksum validate, `go test -race ./...`, `go build ./...` | 3 packages `ok` (`cmd/migrate`, `internal/config`, `internal/platform`, reported cached), 2 packages no test files (`cmd/bff`, `cmd/seed`), 0 failures — **pass** |
| mobile | `pub get`, `gen-l10n`, `analyze --fatal-infos` (`No issues found!`), `dart format` check, `flutter test`, debug APK build | **12 tests passed** — **pass** |
| artifact | two no-cache builds equal ID; `/healthz` and `/readyz` probes | 2/2 probes pass — **pass** |
| security | gitleaks full history | 13 commits, 0 leaks — **pass** |

Counts are carried from the run log above; they are not re-measured outside CI.
Backend and mobile totals are not merged.

## 5. Per-platform results

| Platform | Result | Note |
|---|---|---|
| backend | PASS | job success; Linux/Go artifact |
| mobile | PASS | Android debug APK smoke only; iOS is not built by this workflow and is not in PR2 scope |
| artifact | PASS | reproducible build gate + runtime probes |
| security | PASS | full-history secret scan |

## 6. Rollback note

PR2 is repository-only: rollback is a revert commit of `d816651`. No runtime
deployment is authorized by PR2, and the image was built in CI and never pushed
to a registry, so there is no published artifact or deployed state to retract.
No schema, auth, money, or infrastructure state is touched.

## 7. Approval

| Decision | Approval | Date |
|---|---|---|
| PR2 scope (`build/g0-deployable-artifact`) | "APPROVE PR2 — `build/g0-deployable-artifact`" — owner KoMaw | pending confirmation; recorded in PR5 |
| PR2 CI-VERIFIED COMPLETE sign-off | owner declaration after run `49096007944` | 2026-12-13 |
| PR2-R (this record) | "APPROVE PR2-R" — owner KoMaw | 2026-12-13 |

## 8. Limits

- No registry push and no deployment; staging is PR3.
- Supply-chain pinning (R-02) and the exported redacted gitleaks report (F-04)
  remain open under `ci/g0-supply-chain`.
- CI proves repository, build, and smoke behaviour only; it is not operations
  evidence and does not substitute for the backup/restore drill (PR4).
- This record does not close G0 or authorize production release.
