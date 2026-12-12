# TEST & EVIDENCE INDEX — NEXUS

**Verified:** 2026-12-09. Counts are from the R1 worktree at HEAD `8553997` + uncommitted changes (a committed tree may differ — the worktree is the implementation).
**Governing rule:** no test-passed claim without executed output; no CI claim without a run ID tied to a SHA (`AGENTS.md §8`, §12).

---

## 1. What was actually executed in this engagement

| Run | Environment | Command | Result | Evidence |
|---|---|---|---|---|
| Auth suite (Round 2) | Disposable PostgreSQL 16.15 `127.0.0.1:55432` + Redis 7 `127.0.0.1:6380` (WSL); migrations **001–016 only**, 017 excluded; destroyed afterwards | `go test ./internal/api -run 'TestEmailRecovery\|TestDeviceLogin'` | **7 passed, 0 failed, 0.643 s** — register → 202 → recover → confirm → rebind → new device 200 / old device 202 | `STAGE1-ROUND2-REPORT.md` |
| Credential revocation probe | GitHub API (no cluster) | PAT user probe | **401** → revoked; anonymous 404 | `STAGE1-ROUND2-REPORT.md` |

**Nothing else has been executed.** No full `go test ./...`, no `flutter test`, no CI run, no fresh-migrate for the current tree. Round 2's environment no longer exists; the result is historical.

## 2. Test inventory (static count)

### Go — 41 files, 188 `func Test*`

`backend/internal/api` — 23 files, **98** functions:

| File | Tests | File | Tests |
|---|---|---|---|
| `scaffold_test.go` | 11 | `coverage_extra_smoke_test.go` | 3 |
| `unit_test.go` | 7 | `coverage3_test.go` | 3 |
| `social_login_test.go` | 7 | `cors_test.go` | 3 |
| `payments_test.go` | 7 | `whisper_channels_test.go` | 2 |
| `email_recovery_test.go` | 7 | `phone_test.go` | 2 |
| `security_pentest_prep_test.go` | 6 | `dsr_test.go` | 2 |
| `moderation_test.go` | 6 | `unit2_test.go` | 1 |
| `integration_test.go` | 6 | `profile_tabs_test.go` | 1 |
| `integration2_test.go` | 6 | `integration3_test.go` | 1 |
| `uploads_test.go` | 5 | `device_login_test.go` | 1 |
| `fault_injection_test.go` | 4 | | |
| `attest_test.go` | 4 | | |
| `sentry_test.go` | 3 | | |

Other `backend/internal` packages — 18 files, **90** functions:

`config` 11, `payments/stripe` 8, `observability/tracers` 8, `socialprov` 6, `crypto` 6, `payments/subscription` 5, `payments/payments` 5, `observability/tracing` 5, `observability/metrics` 5, `auth/jwt` 5, `ratelimit` 4, `observability/sentry` 4, `email` 4, `attest/devcheck` 4, `attest/attest` 4, `store` 3, `gauth/token` 2, `covergate/gate` 1.

Integration-tagged files (`integration*_test.go`) require a dedicated DB and Redis; `resetDB` calls `FlushDB`, so they must never point at a shared Redis.

### Dart — 5 files, 33 declarations

| File | Declarations |
|---|---|
| `api_test.dart` | 9 |
| `login_test.dart` | 8 |
| `social_login_test.dart` | 8 |
| `widget_test.dart` | 7 |
| `phone_test.dart` | 1 |

No `integration_test/` directory exists in `mobile/`. No golden tests.

## 3. Commands and prerequisites (exact)

Owner host: Windows, **no** docker/psql/make/python on PATH; PG16 binaries at `C:\Program Files\PostgreSQL\16\bin`; a WSL Redis is usable on a non-dev port.

```bash
# backend (from backend/)
go build ./...
go test ./... -count=1
go test -race ./... -count=1

# integration — needs DB+Redis; env names are unprefixed (C-8)
#   TEST_SOCIAL_URL, TEST_DATING_URL, TEST_REDIS_ADDR
go test -tags=integration ./... -count=1

# migrations — env only; no version/up/down subcommands (C-7)
MIGRATIONS_URL=postgres://... MIGRATIONS_DIR=../migrations go run ./cmd/migrate
bash scripts/migrate.sh          # psql runner; re-applies every *.sql, no applied-tracking (S-06)

# Flutter (from mobile/)
flutter pub get
flutter analyze
flutter test
flutter build appbundle --release   # requires android/key.properties (local-only)

# repo sanity (if present in the snapshot)
bash scripts/bootstrap.sh
```

Do not run with `OTP_DEBUG=1` outside development. Never print env values, tokens, or DSNs.

## 4. Historical evidence files (not re-verified this round)

| File / doc | Date | Claim | Status |
|---|---|---|---|
| `evidence/logs/go-tests-final.log` | ≤ 2026-11 | suite green | historical; predates F-1 and 016/017 changes |
| `evidence/coverage.out` | ≤ 2026-11 | coverage profile | historical |
| `READINESS.md` | 2026-11-07 | gate claims | document claim, not a run |
| `docs/MASTER_PLAN_STATUS.md` | 2026-11-08 | phase status | document claim, not a run |
| `BASELINE-TEST-REPORT.md` (R3) | 2026-12-07 | baseline attempt | read it as narrative; no run ID |

## 5. Unverified — do not claim as tested

- Any `go test` result other than the 7 auth tests.
- All of `flutter analyze`, `flutter test`, `flutter build appbundle`.
- Fresh-DB migration of 001→017 (017 has never been applied anywhere in evidence).
- Integration tests (no dedicated DB/Redis was provisioned this engagement beyond Round 2's, which excluded 017).
- Load/performance numbers, backup/restore, DR drill.
- Any CI workflow run (`ci.yml`, `release.yml`); the root `ci.yml` duplicate has never run for this tree.
- Google/Apple token verification, Stripe webhook signatures, Play Integrity.

## 6. Evidence file contract

Every future run writes `evidence/<item-id>.md`:

```markdown
# evidence/<item-id>.md
- Item / PR:
- Commit SHA:
- CI run:
- Commands + result:        # masked output, exact commands
- Tests added:
- Manual verification:      # device/browser + screenshot path for UI
- Rollback note:
- Docs updated:
- Approver / date:
```

A screenshot without a SHA is not evidence; a local green is not CI green (§12).
