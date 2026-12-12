# D-024 — Global cross-platform objective (Android + iOS)

- **Status:** **ACCEPTED AND CLOSED 2026-12-12 — owner sign-off recorded**; the nine documentation
  paths are committed and pushed at `c2e6c61`, with CI run `49003347712` green for that SHA; the
  acceptance record was committed at `dda8a68` (CI run `49005160962` green). The code audit baseline
  is `79d6808` and the audit describes that code only. The document set was committed at `d23dd8f`
  and revised at `c2e6c61`.
- **Scope of this record:** product/platform objective and the evidence rules that follow from it.
  It creates no product code and changes no migration, contract, or remote.
- **Supersedes:** the line "iOS (owner directive: Android-only for launch)" in
  `IMPLEMENTATION-ROADMAP.md` §5, and any earlier directive that limits releases to Android.
- **Does not supersede:** D-021 (store payments — still open), D-022 (Flutter Web dashboard),
  D-023 (GCP KMS + Play Integrity — implementation open), INV-01…INV-12, S-01…S-08, or the ratified
  layout C-2.

## Context

Phases 0–1 were built and verified for **Android only**: `apps/mobile` has an `android/` target and
no `ios/` directory, CI builds a dev APK on `ubuntu-24.04`, and the performance/gate documents are
Android-framed. On 2026-12-12 the owner set a new objective and, in the same session, chose the
market posture and the recording method:

- Objective: **Global Premium Social & Business Platform — Android + iOS**, with Architecture,
  Performance, Security, Reliability and Release Strategy managed cross-platform.
- Market posture: **Myanmar-first, global-ready**.
- Recording: this ADR plus `evidence/cross-platform-readiness.md`, indexed in `docs/FILE-INDEX.md`.
- Environment: **no Mac and no Apple Developer account** (owner confirmation in session,
  2026-12-12; no enrollment/account evidence exists in the repository). iOS **signing, TestFlight,
  and store submission** are unavailable; creating the iOS target and an unsigned simulator build
  on a macOS CI runner do **not** require enrollment.

The decision follows a re-check of the supplied artefacts. In this repository the full prototype
`nexus-social-shell-v16.html` exists (315,899 B, 21 `<section class="screen">` elements);
`nexus-social-shell-v16.min.html` and `docs/production-guide/02-DEVELOPMENT.md` do not exist here
(0 files each). The prior `NEXUS-Production-Upgrade-Plan-Complete-Both-Global.md` is present but
untracked, and it states in its own §1 that the Go/Flutter/dashboard source was **not audited**.
It is therefore a **proposal**, not a code audit.

## Decision

1. **Platforms.** Android and iOS are both first-class Flutter targets. Neither is a port of the
   other; both consume the same Go backend and GraphQL contract. The web dashboard remains a
   separate surface under D-022 and is not a substitute for either mobile platform.

2. **Market posture.** Myanmar stays the first launch market. "Global-ready" means market-specific
   behaviour is **configuration, not hard-coded logic**: price/currency presentation, locale and
   copy, privacy rules, time zones, and store metadata. It does **not** authorise a simultaneous
   worldwide launch; each additional market needs its own gated decision.

3. **Architecture is unchanged.** Single Go module `backend/` (Go 1.27.5), PostgreSQL 16 + PostGIS,
   Redis, GraphQL BFF, forward-only migrations from `001`, Flutter at `apps/mobile`. iOS support
   must not fork the backend or the data model.

4. **Cross-platform quality gates.** Every release gate needs per-platform evidence. Android
   evidence does not close an iOS item, and vice versa. The minimum mapping is:

   | Concern | Android (Phase 1 status) | iOS (to be built) |
   |---|---|---|
   | Token storage | Keystore-backed storage code (runtime path not device-tested) | Keychain; `IOSOptions` accessibility to be chosen |
   | Platform integrity | Play Integrity — not implemented (D-023) | App Attest (proposal) |
   | Push | FCM (not implemented) | APNs (not implemented) |
   | Build/release | Gradle flavors dev/stg/prod; AAB/APK | Xcode schemes/configurations for the same flavors; IPA/TestFlight |
   | CI | `ubuntu-24.04` | macOS runner with a pinned Xcode |
   | Store | Play Console | App Store Connect |

5. **Release strategy.** Both platforms ship version parity, staged rollout, and a rehearsed
   rollback. Android: signed AAB → Play staged rollout. iOS: signed IPA → TestFlight → phased App
   Store release. Neither store submission may proceed while D-021 (store payments) is open.

6. **iOS is PROPOSED until evidenced.** Creating the iOS target, a macOS CI job, signing assets,
   TestFlight, and App Store metadata are planned work. Until a green iOS build exists, every iOS
   item is labelled "proposed", never "verified".

7. **Evidence taxonomy is mandatory.** All statements are recorded in one of three buckets:
   **exists in source** (measured), **verified with evidence** (command output, CI run ID, evidence
   file), or **proposed** (not yet built). A document claim, an HTML prototype behaviour, or a
   plan is never promoted to "verified". Existing Phase 0 documents remain **snapshots at
   `c23120f`**; they are not current status.

## Consequences

- `evidence/cross-platform-readiness.md` records the measured Android baseline, the iOS gap, the
  Apple prerequisites, and the proposed sequencing. It is not a build result.
- `IMPLEMENTATION-ROADMAP.md` §5 still contains the superseded Android-only line; amending it
  requires a separate authorised edit (not part of this record).
- iOS flavours are **not** implemented: the dev/stg/prod flavours exist only in
  `android/app/build.gradle.kts`. Xcode schemes/configuration are required before any iOS build.
- Android release signing is still the debug key (Phase 14 item); this applies to both stores.
- Apple compliance items must be planned, not discovered at submission: Sign in with Apple when a
  third-party sign-in such as Google is offered; in-app account deletion; IAP for digital goods;
  privacy manifest; dating age rating; local-network/ATS handling for the `http://` dev API base.
- Performance budgets need iOS counterparts (cold/warm start, scroll, crash-free sessions) on
  named physical devices. None exist today.

## Acceptance

This ADR records the owner decision made on 2026-12-12 and its acceptance. The nine documentation
paths — this ADR, the six `docs/audit/` documents, `evidence/cross-platform-readiness.md`, and
`docs/FILE-INDEX.md` — were committed and pushed at `c2e6c61`; CI run `49003347712` completed
successfully for that SHA (security, backend, mobile); and the owner signed off on 2026-12-12.
This acceptance is **closed** as of 2026-12-12; the closure record is commit `dda8a68` with CI run
`49005160962` green. Closure covers the documentation criteria only. It does not approve production
deployment, worldwide launch, or any unverified implementation. Any reversal of items 1–3 requires a
new ADR that names this one.
