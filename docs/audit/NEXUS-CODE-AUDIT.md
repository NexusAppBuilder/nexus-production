# NEXUS — CODE AUDIT

- **Date:** 2026-12-12 (Asia/Yangon)
- **Code baseline:** `79d6808da27e33450274ab20b6ba860f7938ef95` (`main`), 112 tracked files. The
  audit describes that code only, not any later source change.
- **Document status:** the v4 document set is committed at `d23dd8f` (parent `79d6808`; current
  local `main` HEAD; not pushed); the v6 edits to this file are **uncommitted**. These documents are
  not contained in `79d6808`. The SHA proves the code that was inspected, not the existence of these
  documents in that commit.
- **Scope:** the code that exists in this repository at that SHA. Absent components are recorded as
  gaps, not as audit failures.
- **Method:** read-only inspection plus command output. No production access, no secret printed.
- **Inputs available:** full prototype `nexus-social-shell-v16.html` (315,899 B, tracked);
  `NEXUS-Production-Upgrade-Plan-Complete-Both-Global.md` (untracked proposal).
- **Inputs absent:** `docs/production-guide/02-DEVELOPMENT.md` (0 files), `nexus-social-shell-v16.min.html`
  (0 files). Claims that depend on them are **BLOCKED**, not verified.
- **Prior context:** Phase 0 documents (`PRODUCTION-AUDIT.md` et al.) are snapshots at `c23120f`.
  They are historical, not current status.

## Status legend

`VERIFIED` evidence exists and was checked · `PARTIALLY VERIFIED` some evidence, scope stated ·
`NOT VERIFIED` no evidence · `BLOCKED` missing input/access · `PROPOSED` recommendation only.

---

## 1. Inventory and build/test evidence

| Area | Measured | Status |
|---|---|---|
| Go files / test functions | 9 / 12 | VERIFIED |
| Dart files / test cases | 27 / 12 | VERIFIED |
| SQL migrations | 1 (`001_bootstrap.sql`) | VERIFIED |
| Backend entrypoints | `bff`, `migrate`, `seed` (seed is a stub) | VERIFIED |
| HTTP surface | `GET /healthz`, `GET /readyz` only | VERIFIED |
| Flutter targets | Android only; `ios/` absent | VERIFIED (absence) |
| l10n | `my`, `en`; key-parity test | VERIFIED |
| CI jobs | backend, mobile, security (Ubuntu only) | VERIFIED |
| Green runs | 48992174636 (`dc96f3d`), 48993017002 (`79d6808`) | VERIFIED |
| Android artifact | dev debug APK 169,290,205 B (local) | VERIFIED (evidence file) |
| iOS artifact | none | NOT VERIFIED |
| Dashboard source | 0 files | VERIFIED (absence) |
| GraphQL server | 0 implementation (name only in `cmd/bff` comment) | VERIFIED (absence) |
| Payment / tax / currency code | 0 references | VERIFIED (absence) |
| Accessibility semantics | 0 references in `lib/` | VERIFIED (absence) |

## 2. Backend

### 2.1 Configuration — `internal/config/config.go`

| Control | Status | Evidence |
|---|---|---|
| Required `NEXUS_ENV`, `NEXUS_DB_DSN`, `NEXUS_JWT_SECRET` | VERIFIED | `Load` collects all problems (`config.go:44-99`) |
| `CHANGE_ME` placeholder rejected | VERIFIED | `isPlaceholder` uses `strings.Contains` (`config.go:109-111`) |
| JWT secret minimum length 32 | VERIFIED | `config.go:82-83` |
| No secret values printed on failure | VERIFIED | messages name the variable only |
| Secret entropy / algorithm check | NOT VERIFIED | length only |
| DSN scheme allow-list | NOT VERIFIED | any pgx-parseable DSN accepted |

### 2.2 HTTP server — `internal/platform/server.go`

- Probes verified: 200 healthy, 503 when the DB ping fails or DB is nil, 405 for non-GET.
- Timeouts set for `ReadHeaderTimeout` and `IdleTimeout`.
- **Absent:** authentication/authorization, request IDs, request logging, CORS, security headers,
  rate limiting, metrics, tracing, TLS. The server is expected behind an edge, but no edge config
  exists (`deploy/nginx/` empty). Status: **NOT VERIFIED / PROPOSED**.

### 2.3 Migration runner — `cmd/migrate/main.go`

| Behavior | Status | Evidence |
|---|---|---|
| Filename contract `NNN_name.sql`, duplicate-version rejection | VERIFIED | `loadMigrations` |
| SHA-256 checksum recorded | VERIFIED | `applyOne` |
| Each file applied in one transaction; tracking row in same tx | VERIFIED | `main.go:230-247` |
| Re-run is a no-op | VERIFIED | `runUp` returns "already current" |
| Forward-only guard (version < highest applied rejected) | VERIFIED | `main.go:212-215` |
| `validate` detects changed/missing applied files | VERIFIED | `runValidate` |
| Concurrent runners serialized | **NOT VERIFIED** | no advisory lock or lock table |
| `up` verifies checksums of already-applied files | **NOT VERIFIED** | skips applied versions; only `validate` checks |
| Long-migration timeout budget | **PARTIALLY VERIFIED** | single 5-minute context for the whole command |

Findings: **B-01** (medium) concurrent `up` can race; add `pg_advisory_lock`. **B-02** (low-medium)
`up` alone does not detect edited applied files; keep `validate` mandatory in CI and deployment.
**B-03** (low) 5-minute cap may be short for large data migrations. **B-04** (info) no `down`
by design (forward-only, S-06).

### 2.4 Seed — `cmd/seed/main.go`

Flag/profile validation and the production `--reset` refusal are real; fixtures are not implemented.
Status: **PARTIALLY VERIFIED** (guard), fixture behavior **NOT VERIFIED**.

## 3. Mobile (Android)

### 3.1 Verified building blocks

| Component | Status | Notes |
|---|---|---|
| Flavors dev/stg/prod (suffixes `.dev`/`.stg`, names) | VERIFIED | Gradle config + APK build |
| Prod requires explicit `API_BASE` | VERIFIED | `env.dart:52-63` throws |
| Token model with 30 s expiry skew | VERIFIED | `token_store.dart` + tests |
| Keystore-backed storage code | PARTIALLY VERIFIED | code present; runtime Keystore path not device-tested |
| Single-flight refresh | VERIFIED | `token_refresher.dart` + 3 concurrent-call test |
| Router (`/`, `/login`), theme tokens, ARB my/en | VERIFIED | analyzer clean, l10n parity test |
| INTERNET-only permission | VERIFIED | `AndroidManifest.xml:4` |

### 3.2 Findings

| ID | Severity | Finding | Evidence |
|---|---|---|---|
| **A-01** | Medium | Dev/stg API base is cleartext `http://10.0.2.2:8080`; no Android network-security config or `usesCleartextTraffic`. With targetSdk 35, cleartext is blocked by default, so the first real call will fail until a debug-only config exists. | `env.dart:62`; manifest has no `networkSecurityConfig` |
| **A-02** | High | Prod only requires a non-empty `API_BASE`; `http://` is accepted. A misconfigured release can ship without TLS. | `env.dart:52-63` |
| **A-03** | High | No iOS target, schemes, Keychain options, or ATS policy (D-024 objective). | `apps/mobile/ios/` absent |
| **A-04** | Low-Medium | `android:allowBackup`/data-extraction rules are not declared, so platform defaults apply. Tokens live in Keystore, but app data backup policy is unspecified. | manifest `application` block |
| **A-05** | Low | Secure store writes three keys non-atomically; a partial write leaves stale keys (read returns null but does not clear them). | `secure_store.dart:39-53` |
| **A-06** | Medium | No accessibility semantics/labels; required by the global acceptance criteria. | 0 `Semantics` references |
| **A-07** | High | Release signing uses the debug key. | `android/app/build.gradle.kts` (recorded in Phase 1) |
| **A-08** | Info | No push, analytics/crash reporting, or offline store yet; `SENTRY_DSN` exists as a define only. | dependency list |

## 4. CI and supply chain

| Item | Status | Evidence |
|---|---|---|
| Backend: fmt/vet/staticcheck/govulncheck/migrate/test -race/build | VERIFIED | green run |
| Mobile: pub get/gen-l10n/analyze --fatal-infos/format/test/dev APK | VERIFIED | green run |
| Secret scan (gitleaks v8.30.1) | VERIFIED | green run |
| Actions pinned to commit SHAs | **NOT VERIFIED** | tags (`@v4`, `@v5`) |
| gitleaks download integrity | **NOT VERIFIED** | tarball fetched without checksum |
| Coverage threshold | **NOT VERIFIED** | no coverage gate |
| SAST / CodeQL / SBOM | **NOT VERIFIED** | none |
| Dependency update automation | **NOT VERIFIED** | no dependabot/renovate config |
| macOS/iOS job | **NOT VERIFIED** | Ubuntu only |
| Release artifact (AAB/IPA) | **NOT VERIFIED** | debug APK only |

Findings: **C-01** pin actions by SHA (medium), **C-02** verify the gitleaks archive checksum
(medium), **C-03** add coverage/SAST/SBOM gates before G7 (proposed), **C-04** add Dependabot
(proposed), **C-05** Node 20 deprecation annotation is non-fatal but should be cleared by bumping
actions.

## 5. Documentation and claims

| Claim | Status | Correction |
|---|---|---|
| "Repository has 0 Go/0 Dart source" | NOT VERIFIED (stale) | true at `c23120f`; false at `79d6808` |
| "No CI exists" | NOT VERIFIED (stale) | CI exists and is green |
| "Prototype has 20 screen sections" (global plan) | NOT VERIFIED | measured **21** in the full HTML |
| "Go/Flutter/dashboard source audited" | BLOCKED | the plan itself says not audited |
| 02-DEVELOPMENT.md conformance | BLOCKED | file absent (repository and session) |
| min/full prototype diff | BLOCKED | min variant absent |

## 6. Verdict

- **Can be claimed now:** the Android Phase 1 foundation is real, builds, tests, migrates, and passes
  CI; existing code has been audited at `79d6808`.
- **Cannot be claimed:** production readiness, iOS support, feature completeness, security
  certification, performance compliance, or store readiness.
- **Audit gaps:** 02-based workflow conformance, min/full prototype diff, any iOS implementation.
