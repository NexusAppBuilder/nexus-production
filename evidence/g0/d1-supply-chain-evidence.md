# G0 supply-chain evidence — D-1 / D-1A (R-02 / F-04)

- **Record date:** 2026-12-13 (Asia/Yangon)
- **Package:** D-1 (action pinning, gitleaks checksum and redacted report,
  govulncheck pin) and D-1A (OSV-Scanner replacement for the GHAS-only
  dependency review), landed on `main` at
  `f26a5e9859f5fc8a46a538315c29e8b3b7ea5228`.
- **Authorization:** D-1C, owner approval "APPROVE D-1C — D-1/D-1A Final
  Evidence Package", 2026-12-13 05:02 (owner-supplied).
- **Verdict:** F-04 is closed for this SHA (checksum verification and retained
  redacted report both present). R-02 is **partially** closed; A5 remains
  partial. G0 remains **PARTIALLY VERIFIED — OPEN**; G7 remains **BLOCKED**;
  production is **NO-GO**.

## 1. Coverage limitation (read before the scan result)

OSV-Scanner covers only manifests and lockfiles it recognizes in this
repository:

- `backend/go.mod` — **7 Go modules** scanned.
- `apps/mobile/pubspec.lock` — **76 pub packages** scanned.

Gradle/Maven transitive dependencies are **not lockfiled in this repository and
are therefore not scanned**. The `dependency-scan` gate cannot fail on a
vulnerability in those ecosystems, and no SBOM or Gradle dependency lock was
produced by D-1A. The green result recorded below means "no vulnerabilities were
reported in the two scanned manifests"; it is **not** full Android dependency
coverage. Adding Gradle dependency locking is a separate decision and is not
authorized by this record.

The pin-enforcement scan is also scoped: it reads `.github/workflows/*.yml` and
`*.yaml` only. The repository currently has no composite actions
(`action.yml`/`action.yaml`), no local `uses: ./...` references, and no
reusable workflows stored elsewhere; those cases would not be covered if added
later. The repository does not use `@sha256:` image-style action references.

## 2. Seven-item gate record

### 2.1 Candidate SHA and remote

| Field | Value |
|---|---|
| Candidate SHA | `f26a5e9859f5fc8a46a538315c29e8b3b7ea5228` (`main`) |
| Previous `main` | `74d952f86f00ad4c6be822a9fd0a7f7e73f02dff` |
| Remote | `git@github.com:NexusAppBuilder/nexus-production.git` (no credentials recorded) |
| SHA-A | `1c374861a4e94a0ba336f5526cc708ae30ace74b` — untouched |

Changed paths between the previous `main` and the candidate SHA:

```
$ git diff --stat 74d952f86f00ad4c6be822a9fd0a7f7e73f02dff f26a5e9859f5fc8a46a538315c29e8b3b7ea5228
 .github/workflows/ci.yml | 118 ++++++++++++++++++++++++++++++++++++++++++-----
 evidence/g0/toolchain.md |  88 +++++++++++++++++++++++++++--------
 2 files changed, 175 insertions(+), 31 deletions(-)

$ git diff --name-only 74d952f86f00ad4c6be822a9fd0a7f7e73f02dff f26a5e9859f5fc8a46a538315c29e8b3b7ea5228
.github/workflows/ci.yml
evidence/g0/toolchain.md
```

Landing was a fast-forward; commit `f26a5e9` has parent `1b20644` and no new
commit was created:

```
$ git cat-file -p f26a5e9 | head -2
tree 350d404c7120a04a9b94d3f167728440322fc957
parent 1b20644eb4f639bc67a1db8b700802aabc40b48c
```

### 2.2 CI run and timings for the candidate SHA

| Field | Value |
|---|---|
| Run | `49111032558` |
| URL | https://github.com/NexusAppBuilder/nexus-production/actions/runs/49111032558 |
| Event / branch | `push` / `main` |
| `headSha` | `f26a5e9859f5fc8a46a538315c29e8b3b7ea5228` — matches the candidate SHA |
| Result | `completed` / `success` |

| Job | Started (UTC) | Completed (UTC) | Duration | Result |
|---|---|---|---|---|
| backend | 12:43:46 | 12:44:47 | 1m 01s | success |
| mobile | 12:43:46 | 12:49:29 | 5m 43s | success |
| artifact | 12:43:47 | 12:45:42 | 1m 55s | success |
| supply-chain | 12:43:47 | 12:43:52 | 5s | success |
| security | 12:43:46 | 12:43:52 | 6s | success |
| dependency-scan | 12:43:46 | 12:43:55 | 9s | success |

Run created 12:43:43Z; final update 12:49:29Z.

Earlier runs, recorded separately and never substituted for the run above:

| Run | SHA | Event | Result | Note |
|---|---|---|---|---|
| `49108503134` | `f26a5e9` | `pull_request` (PR #1) | success, 6/6 | pre-landing verification of the same tree |
| `49101851223` | `f26a5e9` | `pull_request` (PR #2) | success, 6/6 | PR #2 event; same SHA, different run |
| `49099769784` | `1b20644` | `pull_request` (PR #1) | **failure** | `security` failed at the GHAS-dependent dependency-review step; artifact, backend, supply-chain, and mobile succeeded. This run remains a failure and is not reclassified |

### 2.3 Commands executed and raw output

Action pins present at this SHA (all 40-hex commit references):

| Action | Reference | Declared version |
|---|---|---|
| `actions/checkout` | `11d5960a326750d5838078e36cf38b85af677262` | v4 |
| `actions/setup-go` | `40f1582b2485089dde7abd97c1529aa768e1baff` | v5 |
| `subosito/flutter-action` | `1a449444c387b1966244ae4d4f8c696479add0b2` | v2 |
| `actions/upload-artifact` | `ea165f8d65b6e75b540449e92b4886f43607fa02` | v4 |

Action-pin enforcement (exact loop from `.github/workflows/ci.yml`, `supply-chain`
job, step "Enforce pinned action references"), run locally at this SHA on
2026-12-13:

```
$ # loop executed verbatim from ci.yml
(no output)
exit status 0
```

A negative fixture was exercised when the control was introduced (injected
`actions/checkout@v4` produced `::error::unpinned action reference` and exit 1);
that fixture run is not part of this record.

gitleaks v8.30.1 checksum. Official asset line fetched on 2026-12-13:

```
$ grep ' gitleaks_8.30.1_linux_x64.tar.gz$' gitleaks_8.30.1_checksums.txt
551f6fc83ea457d62a0d98237cbad105af8d557003051f41f3e7ca7b3f2470eb  gitleaks_8.30.1_linux_x64.tar.gz
```

Verification in CI (run `49111032558`, `security` job):

```
$ grep ' gitleaks_8.30.1_linux_x64.tar.gz$' /tmp/gitleaks_checksums.txt \
    | sed 's#gitleaks_8.30.1_linux_x64.tar.gz#/tmp/gitleaks.tar.gz#' \
    | sha256sum -c -
/tmp/gitleaks.tar.gz: OK
```

gitleaks scan (full history, redacted report):

```
$ /tmp/gitleaks git . --redact --verbose --log-opts="--all" \
    --report-format json --report-path gitleaks-report.json
INF 16 commits scanned.
INF scanned ~1236743 bytes (1.24 MB) in 368ms
INF no leaks found
```

Redaction check (CI step "Verify report redaction"):

```
findings=0 unredacted_secret_fields=0
```

OSV-Scanner v2.7.1 checksum. Official asset line fetched on 2026-12-13:

```
$ grep ' osv-scanner_linux_amd64$' osv-scanner_SHA256SUMS
fb7dab19a8bd9bbe5c3189f09d4b7ee1820c9553a23bac202648a56efd2f6ee8  osv-scanner_linux_amd64
```

Verification in CI (run `49111032558`, `dependency-scan` job):

```
/tmp/osv-scanner: OK
```

OSV scan (gate: any reported vulnerability fails the job):

```
$ /tmp/osv-scanner scan source -r . --format json --output-file osv-report.json
Scanning dir .
Scanned .../apps/mobile/pubspec.lock file and found 76 packages
Scanned .../backend/go.mod file and found 7 packages
End status: 74 dirs visited, 231 inodes visited, 2 Extract calls, 16.0138ms elapsed
```

The job exited 0 and uploaded an empty `results` array (see §3). govulncheck
v1.11.0 in the backend job printed:

```
No vulnerabilities found.
```

gofmt, `go vet`, and staticcheck reported no output at this SHA; the backend
build completed in the same job.

Secrets: CI logs mask the DSN values (`NEXUS_DB_DSN: ***...`). The JWT value
shown in the log is the CI-only constant already committed in the workflow; no
credential value is recorded in this document.

### 2.4 Test counts and pass/fail totals

Backend (source: run `49111032558`, backend job log):

```
?   	nexus/cmd/bff	[no test files]
ok  	nexus/cmd/migrate	(cached)
?   	nexus/cmd/seed	[no test files]
ok  	nexus/internal/config	(cached)
ok  	nexus/internal/platform	(cached)
```

5 packages: 3 `ok`, 2 `[no test files]`, 0 failures.

Mobile (source: run `49111032558`, mobile job log):

```
No issues found! (ran in 7.9s)                 # flutter analyze --fatal-infos
Formatted 27 files (0 changed) in 0.03 seconds. # dart format check
12 tests passed.
```

12 of 12 tests passed (the log lists each of the 12 test names with a passing
marker; the marker is omitted from this transcription). The debug APK smoke
build completed:

```
Built build/app/outputs/flutter-apk/app-dev-debug.apk
```

Totals are reported per platform and are not merged into a single number.

### 2.5 Per-platform results

| Platform | Job result | Evidence |
|---|---|---|
| Backend (Go 1.27.5) | success | 3 packages ok, 2 no-test, 0 fail; govulncheck clean; build ok |
| Mobile (Flutter 3.50.1) | success | 12/12 tests; analyze clean; format clean; debug APK built |
| Supply-chain controls | success | pin scan exit 0; limits stated in §1 |
| Security | success | checksum OK; 16 commits; no leaks; findings=0, unredacted=0 |
| Dependency scan | success | checksum OK; 76 + 7 packages; empty results |

No platform result is substituted for another, and CI is not presented as an
operational drill.

### 2.6 Rollback

This package is repository-only: one workflow file and one toolchain manifest.
Rollback is a revert commit on `main` that restores the previous workflow and
manifest (a new commit; never `reset`, rebase, or history rewrite). No schema,
authentication, money, or infrastructure state is involved, and no deployment
occurred. The previous `main` was `74d952f`.

### 2.7 Approvers and dates

| Decision | Approval | Date |
|---|---|---|
| D-1 — pins, gitleaks checksum/report, govulncheck pin | "APPROVE D-1 — ci/g0-supply-chain" | 2026-12-13 02:34 (owner-supplied) |
| D-1A — OSV-Scanner replacement for GHAS dependency review | owner decision line | **Not recorded — the owner has not supplied the decision date/time.** Do not infer or backfill |
| D-1A landing method B | "APPROVE D-1A LANDING METHOD B" | 2026-12-13 03:17 (owner-supplied) |
| D-1B — PR #1 landing to `main` | "APPROVE D-1B — PR #1 landing to main" | 2026-12-13 04:33 (owner-supplied) |
| D-1C — this evidence package | "APPROVE D-1C — D-1/D-1A Final Evidence Package" | 2026-12-13 05:02 (owner-supplied) |

The D-1A landing approval (03:17) is a landing authorization, not the date of
the D-1A scope decision.

## 3. Retained artifacts

Both artifacts were downloaded from run `49111032558` on 2026-12-13, inspected,
and hashed. Sizes are given as uploaded archive size and extracted JSON size.
Because the CI retention is 30 days, the raw JSON is transcribed here (and the
same content is committed under `evidence/g0/artifacts/`).

| Artifact | ID | Archive | Extracted | SHA-256 of extracted JSON | Expires |
|---|---|---|---|---|---|
| `osv-scanner-report` | `16675196096` | 239 B | 124 B | `54345d5194d238b6017d0f3181f392109ce35023cc6b4bdfa8c134943dcb578e` | 2027-01-12T12:43:51Z |
| `gitleaks-report` | `16674991462` | 159 B | 3 B | `37517e5f3dc66819f61f5a7bb8ace1921282415f10551d2defa5c3eb0985b570` | 2027-01-12T12:43:49Z |

`osv-scanner-report` content (verbatim):

```json
{
  "results": [],
  "experimental_config": {
    "licenses": {
      "summary": false,
      "allowlist": null
    }
  }
}
```

`gitleaks-report` content (verbatim): `[]` (three bytes including the trailing
newline).

The gitleaks report contains no finding objects, so there is no `Secret` field;
the CI redaction check independently reported `findings=0
unredacted_secret_fields=0`.

## 4. What this record does and does not close

- **F-04 (for this SHA): closed.** The gitleaks binary checksum was verified
  against the official release asset, the scan was clean, the redacted report
  was uploaded and retained, and its content is reproduced above. Trust is
  anchored to the official GitHub release checksum asset; upstream release
  compromise remains outside this control.
- **R-02: partially closed.** Actions are pinned and enforced; govulncheck and
  OSV-Scanner are version-pinned with checksums. Service images
  (`postgis/postgis:16-3.4`, `redis:7`) remain tag-referenced.
- **A5: remains partial.** Per-run toolchain capture and image digest pinning
  are not complete.
- **G0: still OPEN.** PR3 (staging), PR4 (backup/restore drill), and PR5
  (consolidation) have not started. G7 remains BLOCKED.
- No production or staging system was accessed, and no claim is made about
  runtime behaviour from this CI evidence.

## 5. Reproduce

From the repository root at `f26a5e9`:

```
# action-pin enforcement (verbatim loop from ci.yml)
# gitleaks checksum and scan
curl -sSfL -o /tmp/gitleaks.tar.gz \
  https://github.com/gitleaks/gitleaks/releases/download/v8.30.1/gitleaks_8.30.1_linux_x64.tar.gz
curl -sSfL -o /tmp/gitleaks_checksums.txt \
  https://github.com/gitleaks/gitleaks/releases/download/v8.30.1/gitleaks_8.30.1_checksums.txt
grep ' gitleaks_8.30.1_linux_x64.tar.gz$' /tmp/gitleaks_checksums.txt \
  | sed 's#gitleaks_8.30.1_linux_x64.tar.gz#/tmp/gitleaks.tar.gz#' \
  | sha256sum -c -
tar -xzf /tmp/gitleaks.tar.gz -C /tmp gitleaks
/tmp/gitleaks git . --redact --log-opts="--all" \
  --report-format json --report-path gitleaks-report.json

# OSV-Scanner checksum and scan
curl -sSfL -o /tmp/osv-scanner \
  https://github.com/google/osv-scanner/releases/download/v2.7.1/osv-scanner_linux_amd64
curl -sSfL -o /tmp/osv-scanner_SHA256SUMS \
  https://github.com/google/osv-scanner/releases/download/v2.7.1/osv-scanner_SHA256SUMS
grep ' osv-scanner_linux_amd64$' /tmp/osv-scanner_SHA256SUMS \
  | sed 's#osv-scanner_linux_amd64#/tmp/osv-scanner#' \
  | sha256sum -c -
chmod +x /tmp/osv-scanner
/tmp/osv-scanner scan source -r . --format json --output-file osv-report.json
```
