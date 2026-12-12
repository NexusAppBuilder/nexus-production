# PRODUCTION AUDIT — NEXUS (Phase 0)

**Date:** 2026-12-12
**Source (owner-designated):** `nexus-production` @ `c23120fae144921ec840603b4bcee31305e497f0`
(`main`, HEAD). The owner explicitly instructed this session to use this repository as the source
and to continue (2026-12-12), overriding the Phase 0 STOP line that normally forbids substituting
the public scaffold repo. That override is recorded here, not silently applied.
**Method:** every number below comes from a command executed in this session; anything taken from a
document is labelled **document claim, unverified**.
**Read-only:** no product source, migration, spec, staged change, remote, or git history was modified.

---

## 1. Repository state

| Fact | Value | Evidence |
|---|---|---|
| HEAD SHA | `c23120fae144921ec840603b4bcee31305e497f0` | `git rev-parse HEAD` |
| Tracked files at HEAD | **26** | `git ls-files \| wc -l` |
| Tracked file types | 20 `.md`, 2 `.html`, 1 `.txt`, `LICENSE`, `.gitignore` | `git ls-files` |
| Tracked Go files | **0** | `git ls-files` |
| Tracked Dart files | **0** | `git ls-files` |
| Tracked SQL files | **0** | `git ls-files` |
| Files on disk (excl. `.git`) | 50 before Phase 0 outputs, of which 21 are `.gitkeep`; 56 after the six files this phase creates | `find` counts |
| Untracked working-tree paths | 9 | `git status --porcelain` |
| Modified tracked files | 3 (`.gitignore`, `docs/FILE-INDEX.md`, `docs/README.md`) | `git status --short` |

Untracked: `.env.example`, `go.mod`, `apps/`, `cmd/`, `deploy/`, `evidence/`, `internal/`,
`migrations/`, `mobile/`.

**Working-tree notes**

- `docs/FILE-INDEX.md` was rewritten earlier in this session at the owner's request (now indexes this
  repo). Not part of Phase 0 output.
- `docs/README.md` is modified with `PERPLEXITY` replaced by `PROJECT` in several lines. This session
  did not write that file; it is flagged as unexplained drift, **not repaired**.
- The scaffold (`cmd/`, `internal/`, etc.) exists only in the working tree; HEAD contains no source.

---

## 2. Baseline commands (actual output)

| Command | Result | Interpretation |
|---|---|---|
| `git rev-parse HEAD` | `c23120fae144921ec840603b4bcee31305e497f0` | stable SHA |
| `go version` | `go1.27.4 windows/amd64` | matches guide 02 §2 local toolchain |
| `go build ./...` | `go: warning: "./..." matched no packages` — exit 0 | **no Go packages exist**; not a build pass |
| `go vet ./...` | warning + `no packages to vet` — **exit 1** | nothing to vet |
| `go test ./...` | warning + `no packages to test` — **exit 1** | zero test packages, zero tests |
| `gofmt -l .` | no output — exit 0 | no Go files to format |
| `flutter --version` | `Flutter 3.50.1 • channel stable`, Dart 3.14.0 | Flutter available; no project to analyze |
| `ls migrations/*.sql` | `No such file or directory`; count 0 | no migrations |
| `flutter pub get` (mobile/dashboard) | **NOT RUN** — no `pubspec.yaml` exists; running it would create project state | not executed |
| fresh-DB migrate | **NOT RUN** — `cmd/migrate` has no Go files, 0 SQL, no compose file | not executable |
| secret scan (private key / `AKIA…` / JWT shapes) | **0 file hits** | no high-signal secrets found |
| placeholder scan (`CHANGE_ME`) | `.env.example`: 2, `deploy/init-roles.sql`: 5 (values not printed) | documented placeholders only |

---

## 3. Present content

| Path | State |
|---|---|
| `README.md` | 2 lines / 144 B — description only, no setup |
| `.gitignore` | 30 lines, covers Go/Flutter/env/IDE (currently modified in working tree) |
| `.env.example` | 20 lines; `NEXUS_*` + D-023 `gcpkms`/`playintegrity`; UTF-8 BOM |
| `go.mod` | module `github.com/zxcvqqqwww-ux/nexus-production`, `go 1.27.4`; no deps |
| `deploy/init-roles.sql` | 18 lines; 5 roles, 6 schemas, USAGE grants; `CHANGE_ME` passwords |
| `docs/` | 21 files: handoff pack + `ATTACHMENTS/` (00-INDEX, AGENTS, 16-GUIDE, upgrade plan, prototype) |
| `nexus-social-shell-v16.html` | 315,899 B UX prototype |
| `cmd/` (7 dirs), `internal/` (8 dirs) | empty — `.gitkeep` only |
| `deploy/nginx/`, `deploy/systemd/` | empty — `.gitkeep` only |
| `migrations/`, `mobile/`, `apps/dashboard/`, `evidence/` | empty — `.gitkeep` only (evidence gains this phase's file) |

---

## 4. Referenced but absent (referencing document → observed)

| # | Path / behavior | Referenced by | Observed |
|---|---|---|---|
| 1 | `go.work` | 02 §1, AGENTS §5 | absent |
| 2 | `backend/go.mod` | 02 §1 | absent (root `go.mod` only) |
| 3 | `backend/cmd/{bff,social,dating,worker,migrate,seed}/main.go` | 02 §1 | absent; root `cmd/*` empty |
| 4 | `backend/internal/{config,platform,auth,identity,social,dating,market,ledger,ops,media,notify,pricing,gen}/` | 02 §1 | absent; root `internal/*` 8 empty dirs, 0 `.go` |
| 5 | `backend/graph/{schema,admin,gqlgen.yml,resolver}/` | 02 §1 | absent |
| 6 | `backend/migrations/` | 02 §1, §7; AGENTS §6.3 | absent; root `migrations/` empty, 0 SQL |
| 7 | `backend/tests/{integration,contract}/` | 02 §1 | absent |
| 8 | `backend/deploy/{init-roles.sql,systemd,nginx,scripts}/` | 02 §1 | absent at that path; root `deploy/init-roles.sql` exists (untracked) |
| 9 | `apps/mobile/{lib,test,integration_test,android,pubspec.yaml}` | 02 §1; AGENTS §6.4 | absent; root `mobile/` empty |
| 10 | `apps/dashboard/{lib,test,integration_test,pubspec.yaml}` | 02 §1; AGENTS §6.5 | absent; `apps/dashboard/` empty |
| 11 | `contracts/{schema.graphql,admin.graphql}` | 02 §1 | absent |
| 12 | `deploy/docker-compose.dev.yml` | 02 §4; AGENTS §6.1 | absent |
| 13 | `deploy/docker-compose.prod.yml`, `deploy/nginx/` | 02 §1 | absent |
| 14 | `scripts/{dev-db.sh,test-integration.sh,race.sh,gen.sh,check-generated.sh}` | 02 §1 | absent |
| 15 | `scripts/preflight.sh`, `scripts/smoke.sh` | AGENTS §6.6–6.7 | absent |
| 16 | `docs/production-guide/` (parts 00–15) | 02 §1; AGENTS §2 | absent (only copies of 00, AGENTS, 16 under `docs/ATTACHMENTS/`) |
| 17 | `.github/workflows/{ci,release,mobile-release}.yml` | 02 §1; AGENTS §2 | absent |
| 18 | `evidence/` | 02 §1 | present, empty before this phase |
| 19 | `Dockerfile.api`, `Dockerfile.web` | prior FILE-INDEX (R1) | absent |
| 20 | `Makefile` | prior FILE-INDEX (R1) | absent |
| 21 | `e2e/k6/` | prior FILE-INDEX (R1) | absent |
| 22 | `logo.png` | 00-INDEX §2 | absent |
| 23 | `nexus-v15-production-blueprint.md` | 00-INDEX §2 | absent |
| 24 | `docs/{ARCHITECTURE,READINESS,MASTER_PLAN_STATUS,STORE_COMPLIANCE,PAYMENT_CERT,DSR_DESIGN,PENTEST_SCOPE,PHASE_D_RECON}.md` | PROJECT-CONTEXT; prior FILE-INDEX (R1) | absent |
| 25 | `cmd/migrate` CLI (`up`, `status`, `validate`) | 02 §7; AGENTS §6.3 | absent; dir empty (known conflict C-7) |
| 26 | `backend/.env.example` | 02 §5 | absent; root `.env.example` exists (untracked) |

---

## 5. Secret scan

- High-signal patterns (PEM private key header, `AKIA…` access-key shape, JWT shape): **0 hits**.
- Placeholder credentials: 2 in `.env.example`, 5 in `deploy/init-roles.sql`, all `CHANGE_ME`.
- No `.env*` file other than `.env.example`. Values were not printed.

---

## 6. Drift / conflicts observed (report only — no side changed)

| ID | Observation | Source A | Source B |
|---|---|---|---|
| C-1/C-2 | Layout is root `cmd/`+`internal/`; approved layout is `backend/cmd`+`backend/internal` with bff/social/dating/worker | repo scaffold | 02 §1, AGENTS §5 |
| C-7 | `cmd/migrate` has no `up/status/validate` implementation | empty dir | 02 §7, AGENTS §6.3 |
| C-8 | This repo's `.env.example` uses `NEXUS_` prefix (compliant) | `.env.example` | AGENTS §9 |
| C-9 | Local Flutter 3.50.1 vs guide CI pin 3.47.x; Go 1.27.4 matches local | `flutter --version`, `go version` | 00-INDEX §5.1 |
| C-10 | Dashboard absent | `apps/dashboard/` empty | D-022 |
| C-11 | No `ops` schema in SQL (only roles/grants) | `deploy/init-roles.sql` | D-002, 03 |
| C-12 | No CI at all (not just duplicate) | no `.github/` | 02 §1, 13 §9 |
| C-13 | No mobile project (no ARB/secure storage/offline/FCM possible to assess) | 0 `.dart` | 06 |
| C-14 | Nginx expected; no edge config of any kind | `deploy/nginx/` empty | 02 §1, 09 |
| — | `docs/README.md` has `PERPLEXITY`→`PROJECT` substitutions not made by this session | working tree | HEAD |

---

## 7. Explicit failure list

1. **F0-01** No Go packages: `go build ./...` matched nothing.
2. **F0-02** `go vet ./...` and `go test ./...` exit 1 (no packages; 0 tests).
3. **F0-03** Zero migrations; fresh-DB migrate cannot run.
4. **F0-04** No Flutter mobile project (`pubspec.yaml` absent).
5. **F0-05** No Flutter Web dashboard project.
6. **F0-06** No CI workflow; no CI run exists for the SHA.
7. **F0-07** No dev/prod compose; local stack cannot be started from the repo.
8. **F0-08** No `contracts/` or `scripts/`; codegen/preflight/smoke unavailable.
9. **F0-09** `docs/production-guide/` absent from the repo (specs live outside).
10. **F0-10** Scaffold is uncommitted; HEAD is documentation-only.

---

## 8. Verified vs unverified

- **Verified:** repository contents, file counts, command outputs, absence of secrets, prototype
  screen count (21 `<section class="screen">` elements).
- **Unverified (document claims):** R1 implementation state in PROJECT-CONTEXT §3–§4 (REST 78 routes,
  Flutter 17 files, etc.) — none of it exists here; "22 screens" claim; all performance numbers.
- **Not run:** Flutter analyze/test, dashboard build, fresh-DB migrate, load/security tests (nothing
  to run).

---

## 9. Next decision needed

A single ADR choosing the layout (root `cmd/`/`internal/` vs `backend/…` and `mobile/` vs
`apps/mobile/`) is the gate before Phase 1. Until it is recorded, Phase 1 code would have to be
written twice.
