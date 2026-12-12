# NEXUS — PRODUCTION RELEASE GATES

- **Date:** 2026-12-12 · **Code baseline:** `79d6808da27e33450274ab20b6ba860f7938ef95` (112 tracked
  files); the audit describes that code only. The document set was committed at `d23dd8f` and this
  text at `c2e6c61` (pushed; CI run `49003347712` green); documentation acceptance is recorded in
  D-024. This is a documentation record, not a release-gate candidate.
- **Rule:** no gate closes without a pushed SHA, a green CI run for that SHA, an evidence file, and a
  named approver. A local run or a chat statement is not gate evidence.
- **Status legend:** VERIFIED · PARTIALLY VERIFIED · NOT VERIFIED · BLOCKED · PROPOSED.

## 1. Gates

| Gate | Theme | Exit criteria | Android | iOS | Overall |
|---|---|---|---|---|---|
| **G0** | Source integrity & baseline | Canonical repo/SHA; reproducible toolchain; CI green; no secrets; audit documents; backup/restore drill; staging exists | **PARTIALLY VERIFIED** — CI + secret scan only; drill/staging absent | NOT VERIFIED (no target) | **PARTIALLY VERIFIED — gate open** |
| **G1** | Build & code quality | fmt/vet/staticcheck/govulncheck; analyzer `--fatal-infos`; unit/widget tests; deterministic build; supply chain pinned; coverage/SAST | **PARTIALLY VERIFIED** — build/test only; supply-chain/coverage/SAST absent | NOT VERIFIED | **PARTIALLY VERIFIED — gate open** |
| **G2** | Database & contracts | Fresh-DB migrate up/no-op/validate; contract schema + generated code reproducible | PARTIALLY VERIFIED (migration only) | same backend | **PARTIALLY VERIFIED — gate open** |
| **G3** | Functional & cross-platform | Feature flows complete on both platforms; parity matrix; regression suite | NOT VERIFIED (2 shells) | NOT VERIFIED | **NOT VERIFIED** |
| **G4** | Security & privacy | Authn/z, storage, integrity, MASVS assessment, deletion/retention, secrets scan | PARTIALLY VERIFIED | NOT VERIFIED | **PARTIALLY VERIFIED — gate open** |
| **G5** | Performance & resilience | Per-platform benchmarks vs targets; offline recovery; load; DR drill | NOT VERIFIED | NOT VERIFIED | **NOT VERIFIED** |
| **G6** | Store-ready binaries | Signed AAB + signed IPA; internal testing tracks; compliance metadata; D-021 closed | NOT VERIFIED (debug key) | NOT VERIFIED | **NOT VERIFIED** |
| **G7** | Production acceptance | All above; rollback rehearsed; on-call/runbooks; owner go/no-go | — | — | **BLOCKED** |

### Verified components (not a closed gate)

| Component | Verified? | Gate it belongs to |
|---|---|---|
| Repository readable at a fixed SHA | yes | G0 |
| CI green (`backend`, `mobile`, `security`) | yes | G0/G1 |
| Secret scan clean (full history) | yes | G0 |
| Go build/vet/staticcheck/govulncheck/test | yes | G1 |
| Flutter analyze/format/test/APK | yes | G1 |
| Backup/restore drill, staging | **no** | G0 |
| Supply-chain pinning, coverage, SAST | **no** | G1 |

**No gate is closed.** Only these components are verified; the gate rows above state the overall
result.

### What is missing per gate

- **G0:** backup/restore drill, staging environment, `02-DEVELOPMENT.md` (or an explicit waiver),
  min prototype if the diff is required.
- **G1:** iOS build evidence; supply-chain pinning (C-01/C-02); coverage/SAST gates.
- **G2:** contract schema, codegen check, migration advisory lock (B-01).
- **G3:** all product features; the prototype has 21 screens, the repo has 2 shells.
- **G4:** authentication, TLS/edge, MASVS/ASVS assessment, privacy operations.
- **G5:** any measurement on either platform; server histograms; load tests.
- **G6:** release signing (Android debug key today), Apple account/signing, D-021 payments.
- **G7:** everything above plus approver sign-off.

## 2. Gate evidence format

Each gate record must contain:

1. Candidate SHA and remote URL (no credentials).
2. CI run URL/ID and job timings for that SHA.
3. Commands executed and raw output (secrets masked).
4. Test counts and pass/fail totals.
5. Per-platform results, never merged.
6. Rollback note for schema/auth/money/infra changes.
7. Approver name and date.

## 3. Approval rules

- The approver is the owner or an explicitly delegated person; delegation is recorded.
- Dating exposure additionally requires confirmed moderation staffing and a P1 SLA (G6).
- Any store submission additionally requires D-021 (payments) closed.
- A gate with one missing row stays open; it is never "conditionally passed".

## 4. Rollback requirements

| Change | Rollback path |
|---|---|
| Schema | forward-only fix migration + restore drill; no `down` migrations |
| Auth/tokens | rotate secrets; revoke sessions (mechanism not yet implemented) |
| Money/ledger | ledger reconciliation + compensating entries (no ledger yet) |
| Mobile binary | halt staged rollout; server remains backward compatible one version |
| iOS binary | halt phased release; TestFlight build for diagnosis |
| Infra | documented restore from backup with RTO/RPO targets (not yet measured) |

## 5. Current verdict

- No gate is closed. On Android, some G0/G1 **components** are verified (CI, secret scan, build,
  test); their **gates** remain open because the exit criteria include drill/staging and
  supply-chain/coverage/SAST evidence.
- **G7 is not close:** no features, no authentication, no iOS, no store binaries, no performance
  data, no backup drill.
- The next gate to advance is **G0**: run a backup/restore drill, define staging, and resolve the 02
  input (upload or waiver). G1's iOS half starts with the iOS target and a macOS CI job.
