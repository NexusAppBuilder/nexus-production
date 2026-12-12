# evidence/phase0-baseline.md

- **Item / PR:** Phase 0 baseline audit (NX-06) — no PR
- **Commit SHA:** `c23120fae144921ec840603b4bcee31305e497f0` (`main`, HEAD)
- **CI run:** none (no CI configuration exists in the repository)
- **Source designation:** owner instructed use of `nexus-production` as source and to continue
  (2026-12-12). This overrides the Phase 0 STOP line that normally forbids substituting the public
  scaffold repo; recorded as an explicit exception.

## Commands + result

| Command | Result |
|---|---|
| `git rev-parse HEAD` | `c23120fae144921ec840603b4bcee31305e497f0` |
| `git ls-files \| wc -l` | 26 tracked files (20 `.md`, 2 `.html`, 1 `.txt`, `LICENSE`, `.gitignore`); 0 `.go`, 0 `.dart`, 0 `.sql` |
| `git status --short` | 3 modified tracked files (`.gitignore`, `docs/FILE-INDEX.md`, `docs/README.md`), 9 untracked paths |
| `go version` | `go1.27.4 windows/amd64` |
| `go build ./...` | `go: warning: "./..." matched no packages`; exit 0 (no packages — not a pass) |
| `go vet ./...` | `no packages to vet`; exit 1 |
| `go test ./...` | `no packages to test`; exit 1 (0 tests) |
| `gofmt -l .` | no output; exit 0 (no Go files) |
| `flutter --version` | `Flutter 3.50.1 • channel stable`; Dart 3.14.0 |
| `ls migrations/*.sql` | no match; SQL count 0 |
| compose/Makefile/Dockerfile/scripts/contracts/e2e/.github checks | all MISSING |
| secret scan (PEM key, `AKIA…`, JWT shapes) | 0 file hits |
| `CHANGE_ME` placeholder count | `.env.example` 2, `deploy/init-roles.sql` 5 (values not printed) |
| prototype screen sections | 21 `<section class="screen">` elements (`grep` count) |
| Flutter analyze/test, dashboard build | **not run** — no `pubspec.yaml` in either location |
| fresh-DB migrate | **not run** — no migrate source, 0 SQL, no compose |

## Tests added

None. Phase 0 is read-only on product source; no test framework exists to add tests to.

## Manual verification

None. No app or server exists to exercise.

## Failure list

F0-01 no Go packages; F0-02 vet/test exit 1; F0-03 zero migrations; F0-04 no mobile project;
F0-05 no dashboard project; F0-06 no CI; F0-07 no compose; F0-08 no `contracts/`/`scripts/`;
F0-09 no `docs/production-guide/` in repo; F0-10 scaffold uncommitted (HEAD is docs-only).

See `PRODUCTION-AUDIT.md` §7 for detail.

## Rollback note

n/a — read-only. Only the Phase 0 documents and this evidence file were created; no product source,
migration, spec, staged change, remote, or history was touched.

## Docs updated

`PRODUCTION-AUDIT.md`, `ARCHITECTURE-GAP-ANALYSIS.md`, `IMPLEMENTATION-ROADMAP.md`,
`PERFORMANCE-BUDGET.md`, `RELEASE-GATES.md`, `evidence/phase0-baseline.md`.

## Approver / date

Pending owner review — 2026-12-12.
