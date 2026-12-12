# NEXUS — ARCHITECTURE GAP ANALYSIS

- **Date:** 2026-12-12 · **Code baseline:** `79d6808da27e33450274ab20b6ba860f7938ef95` (112 tracked
  files); this analysis describes that code only. The v4 document set is committed at `d23dd8f`
  (parent `79d6808`; current local `main` HEAD; not pushed); the v6 edits to this document are
  **uncommitted**.
- **Target:** Global Premium Social & Business Platform — one Flutter application core, Android + iOS
  native releases, one Go/GraphQL/PostgreSQL/Redis backend (D-024).
- **Rule:** a component is "present" only if source exists at the SHA. Design documents are not
  implementation.
- **Status legend:** VERIFIED · PARTIALLY VERIFIED · NOT VERIFIED · BLOCKED · PROPOSED.

---

## 1. Target layers vs repository

| Target layer | Components | Present at `79d6808` | Status |
|---|---|---|---|
| **Shared Flutter core** | UI, state, localization, API client, offline sync, validation, design system | UI shells (2), Riverpod providers, HTTP/GraphQL/WS clients, ARB my/en, token model; **no offline store, no validation layer, no design-system package** | PARTIALLY VERIFIED |
| **Android platform** | Flutter/AAB, FCM, Keystore, Play Integrity | Android target, Gradle flavors, Keystore storage code; **no FCM, no Play Integrity** | PARTIALLY VERIFIED |
| **iOS platform** | Flutter/IPA, APNs, Keychain, App Attest | **nothing** (`ios/` absent) | NOT VERIFIED |
| **Backend BFF** | Go, GraphQL schema/resolvers, authn/z | Go process + probes; **no GraphQL server, no auth** | PARTIALLY VERIFIED |
| **Backend services** | Identity, social, dating, business, media, notifications, payments, workers | **0 of 8 service domains implemented**; only `identity.schema_version` exists. Binaries per C-2: 3 of 6 present (`bff`, `migrate`, `seed`); `social`, `dating`, `worker` absent | NOT VERIFIED |
| **Data** | PostgreSQL schemas + migrations, Redis usage | 1 migration (`identity.schema_version = 1`); 6 schemas in `init-roles.sql`; **no tables, no Redis code, no PostGIS use** | PARTIALLY VERIFIED |
| **Operations** | Nginx/TLS, systemd, monitoring, backup | dev compose + scripts; **no edge, no units, no monitoring, no backup drill** | NOT VERIFIED |
| **Dashboard** | D-022 Flutter Web | empty `apps/dashboard/` | NOT VERIFIED |

## 2. Shared core assessment

| Concern | Present | Gap |
|---|---|---|
| Localization | `my`, `en` ARB, parity test | no additional locales; no plural/RTL audit; global market list undefined |
| State | Riverpod `ProviderScope` + providers | no feature state, no error boundary, no offline queue |
| Networking | bearer header, `ApiError`, GraphQL POST, WS connect | no retry/backoff policy, no idempotency keys, no pinning |
| Security | token store abstraction, Keystore implementation | iOS Keychain unimplemented; no integrity check; no biometric gate |
| Validation | none | input/schema validation is server-only by design but no client schema |
| Design system | theme tokens + Material 3 | no component library; prototype fidelity unassessed |
| Accessibility | none | no semantics/labels/dynamic-type tests |

**Adapter boundary is missing.** Platform-specific integrations are currently implicit (Gradle
flavors, a plugin call). D-024 requires explicit adapters. Proposed interfaces:
`PlatformSecurity` (Keystore/Keychain), `Integrity` (Play Integrity/App Attest), `Push` (FCM/APNs),
`Billing` (Play Billing/StoreKit), `DeviceInfo`. Status: **PROPOSED**.

## 3. Prototype vs implementation

- Full HTML is available and measured: **21** `<section class="screen">` elements.
- The prior global plan says 20 — **NOT VERIFIED** (document claim).
- The minified variant is not available — min/full diff **BLOCKED**.

| Product area | Screens (prototype) | Implemented production flows |
|---|---|---|
| Auth / register / device-blocked | 3 | 0 — `/login` is a placeholder |
| Feed / discover / nearby | 3 | 0 — `/` shows flavor + API base only |
| Chat / chats | 2 | 0 |
| Profile / settings / privacy | 3 | 0 |
| Business / page / claim | 3 | 0 |
| Group / device migration / localization | 3 | 0 |
| Dating / dating-config | 2 | 0 |
| Moderation / infra panel | 2 | 0 |
| **Total** | **21** | **0 production screens; 2 shells** |

## 4. Invariants and gates

- INV-01…INV-12 are **untestable** today: no auth, feed, ledger, chat, or moderation code exists.
  This is a coverage gap, not a violation.
- S-06 (forward-only migrations): **PARTIALLY VERIFIED** — runner enforces order and checksums, but
  no concurrent-run lock (see code audit B-01).
- S-07 (secrets fail boot): **VERIFIED** for the BFF config loader.
- S-08 (evidence): **PARTIALLY VERIFIED** — Phase 0/1 evidence files exist; this audit adds a
  cross-platform baseline; no gate approver has signed.
- S-01 (double-entry ledger): **NOT VERIFIED** — no ledger code.

## 5. Contradictions that must be resolved by decision

| # | Conflict | Sources | Consequence |
|---|---|---|---|
| 1 | Dashboard stack: Flutter Web vs React vs omitted | D-022; global plan §1; new target diagram | Cannot plan dashboard work or CI |
| 2 | Android-only launch vs Android+iOS | `IMPLEMENTATION-ROADMAP.md` §5 (superseded); D-024 | Roadmap file still states the old rule |
| 3 | Payment model: global rule vs per-country adapters | global brief §3; D-021 open | Blocks both stores |
| 4 | Prototype screen count 20 vs 21 | plan; measured HTML | Use measured 21 |
| 5 | Global requirements not yet binding | brief §3; D-024 principle only | Tax/DR/MASVS need a ratified record (proposed D-025) |
| 6 | 02-DEVELOPMENT.md conformance | brief; file absent | Workflow/layout conformance **BLOCKED** |

## 6. Gap summary

| Layer | Gap |
|---|---|
| iOS | Every target iOS component is absent (target, schemes, signing, Keychain, APNs, App Attest). "100 % gap" means **nothing exists**, not that an iOS build failed |
| Product features | 100 % of production flows (2 shells only) |
| Backend services | 0/8 service domains implemented; 3/6 binaries present (bff, migrate, seed) |
| Data | 0 domain tables; 1 version row |
| Payments/tax | 0 code; D-021 open |
| Security certification | no MASVS/ASVS assessment, no auth |
| Operations | no edge/TLS, monitoring, backup drill |
| Performance | no measurement on either platform |

The Android foundation is real; everything product-shaped and everything iOS-shaped is ahead.
