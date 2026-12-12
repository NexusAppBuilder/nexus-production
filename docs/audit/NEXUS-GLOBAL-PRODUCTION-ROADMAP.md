# NEXUS — GLOBAL PRODUCTION ROADMAP

- **Date:** 2026-12-12 · **Code baseline:** `79d6808` (112 tracked files); this roadmap is based on
  that code only. The v4 document set is committed at `d23dd8f` (parent `79d6808`; current local
  `main` HEAD; not pushed); the v6 edits to this roadmap are **uncommitted**. · **Basis:** D-024
  (Android + iOS, Myanmar-first/global-ready), this audit set, and the owner's Phase 0–7 outline.
- **No dates are invented.** Ordering and gates only.
- **Status legend:** VERIFIED · PARTIALLY VERIFIED · NOT VERIFIED · BLOCKED · PROPOSED.

## 1. Entry state

| Item | Status | Evidence |
|---|---|---|
| Canonical repository and SHA | VERIFIED | `NexusAppBuilder/nexus-production` @ `79d6808` |
| Android foundation (build, test, migrate, CI) | VERIFIED | runs 48992174636, 48993017002 |
| iOS foundation | NOT VERIFIED | no `ios/` target |
| Owner-supplied `02-DEVELOPMENT.md` | BLOCKED | absent |
| Prototype (full) | VERIFIED available | 315,899 B, 21 screens |
| Prototype (min) | BLOCKED | absent from repository/session |
| Apple environment | **BLOCKED — owner confirmation recorded 2026-12-12** (session answer: no Mac/no account); no enrollment or account evidence exists. This blocks **signing, TestFlight, and store submission only**; the iOS target and an unsigned simulator build do not need enrollment | — |

## 2. Phases

| Phase | Scope | Entry criteria | Exit evidence | Status |
|---|---|---|---|---|
| **0. Baseline & source audit** | Canonical SHA; toolchain; test/CI inventory; prototype vs code separation | Owner-designated source | This audit set; `evidence/cross-platform-readiness.md` | PARTIALLY VERIFIED (02/min blocked) |
| **1. Cross-platform architecture** | Shared-core assessment; Android/iOS adapter design; API/state/auth/offline review; feature-parity matrix | Phase 0 docs accepted | Android + iOS targets build; parity matrix; adapter interfaces | PARTIALLY VERIFIED (Android only) |
| **2. Security & data protection** | Authn/z, secure storage both platforms, integrity, privacy/retention/deletion, MASVS assessment | iOS target exists; D-023 decided | Threat model; MASVS/ASVS checklist; tests; evidence | NOT VERIFIED |
| **3. Product features** | Feed, chat/realtime, discovery, business/marketplace, dating/safety, notifications | Phase 2; schemas/contracts; moderation staffing for dating | Per-feature gates G2–G6 with tests | NOT VERIFIED |
| **4. Globalization** | Locales, ISO 4217 currency, UTC storage, per-country payment/tax adapters, regional privacy | Phase 3; D-021 (payments) closed; D-025 (global requirements) ratified | Region config; adapter tests; legal review | PROPOSED |
| **5. Performance & reliability** | Per-platform benchmarks, offline/network recovery, battery/memory, load/stress, DR decision | Phase 3–4; named devices/datasets | Measured p50/p95; load reports; DR drill | NOT VERIFIED |
| **6. Store release** | Signed AAB, signed IPA, Play internal, TestFlight, compliance | Phase 5; signing assets; store metadata | Store-ready binaries; review submissions | NOT VERIFIED |
| **7. Production acceptance** | All CI green, security review, both release gates, backup/restore, approver sign-off | Phase 6; approver named | Signed gate record on a pushed SHA | BLOCKED (requires all above) |

## 3. Critical path

1. **Decide the missing inputs:** upload `02-DEVELOPMENT.md` (workflow conformance) or explicitly
   waive it; upload the min prototype only if the min/full diff matters. Neither blocks Phase 1
   Android work; both block conformance claims.
2. **iOS target + macOS CI (I1–I2):** create `ios/` and a macOS job with an unsigned simulator
   build — no Apple account required; this is the first real cross-platform evidence.
3. **Apple enrollment + signing (I3):** organisation vs individual, bundle-id registration,
   provisioning, TestFlight. Required only from the signing step onward, not for I1–I2.
4. **Security baseline:** prod HTTPS enforcement, network-security config, migration locking,
   CI supply-chain pinning — these are small and independent (see §4).
5. **Payments decision (D-021)** before store submission; **moderation staffing** before dating is
   reachable; **dashboard stack** before dashboard work.
6. Features → globalization → performance → release gates.

## 4. First ten reviewable changes (proposed, no dates)

| # | Change | Exit evidence |
|---|---|---|
| 1 | Land this documentation set: D-024 + the six `docs/audit/` documents + `evidence/cross-platform-readiness.md` + `docs/FILE-INDEX.md` (9 paths) | CI green for the docs commit |
| 2 | Require `https://` for prod `API_BASE`; add debug-only cleartext config | Unit test + analyzer green |
| 3 | Migration advisory lock; verify applied checksums during `up` | New tests; fresh-DB run |
| 4 | Pin CI actions by SHA; verify gitleaks archive checksum; add Dependabot | CI green |
| 5 | iOS target + dev/stg/prod schemes (`flutter create --platforms=ios`) | Unsigned simulator build on macOS |
| 6 | macOS CI job (analyze/test/unsigned build) | Green macOS run ID |
| 7 | Keychain `IOSOptions` + tests; ATS policy (prod HTTPS only) | iOS tests + evidence |
| 8 | Backup/restore drill for the dev DB | Restore log with row counts (no PII) |
| 9 | GraphQL contract skeleton (`contracts/`) + codegen | Generated code reproducible in CI |
| 10 | Accessibility baseline (semantics, dynamic type, contrast) | Audit notes + tests |

## 5. Decision dependencies

| Decision | Blocks | Owner action |
|---|---|---|
| Apple enrollment / bundle ids | signing, TestFlight, store submission (I3+) | Enroll; record ids (no secrets) |
| D-021 store payments | Phase 4, 6 on both stores | Decide provider model |
| D-025 global requirements (tax, privacy, DR, MASVS) | Phase 4/5 acceptance | Ratify as a decision record |
| Dashboard stack (D-022 vs React vs omit) | dashboard, admin ops | Choose one. **Unresolved:** D-022 (Flutter Web) remains the only ratified record; the global plan's React mention and the new two-platform diagram are not decisions |
| Moderation staffing | dating release | Confirm staffing + SLA |
| `02-DEVELOPMENT.md` | conformance claims | Upload or waive explicitly |

## 6. Definition of done (per item)

A pushed SHA + green CI run ID + test output + evidence file under `evidence/` + rollback note for
schema/auth/money/infra changes + named approver. A local run, chat statement, or plan is not gate
evidence.
