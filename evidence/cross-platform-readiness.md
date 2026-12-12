# Cross-platform readiness audit — Android + iOS

- **Date:** 2026-12-12 (Asia/Yangon)
- **Source:** `nexus-production` @ `79d6808da27e33450274ab20b6ba860f7938ef95` (the audited code
  baseline), remote `git@github.com:NexusAppBuilder/nexus-production.git`. The evidence set was
  committed at `d23dd8f` and this text at `c2e6c61` (pushed; CI run `49003347712` green, owner
  sign-off 2026-12-12).
- **Decision basis:** `docs/decisions/D-024-global-cross-platform.md` (owner decision recorded and
  accepted 2026-12-12; committed at `c2e6c61`) — Myanmar-first, global-ready
- **Method:** read-only inventory and command output on the working tree; no build, no signing, no
  store call, no secret printed. Numbers below are measured unless labelled **proposal**.
- **Owner environment:** no Mac, no Apple Developer account — **owner-confirmed in session
  2026-12-12**; no enrollment or account evidence exists. The missing account blocks **signing,
  provisioning, TestFlight, and store submission only**; creating the iOS target and producing an
  unsigned simulator build (including on a GitHub macOS runner) does not require enrollment.

---

## 1. Result in one line

Android is built and CI-verified at the Phase 1 level. **iOS does not exist in the source tree and
has never been built or signed.** Every iOS item below is a proposal, not a verification.

## 2. Measured baseline (commands run 2026-12-12)

| Fact | Value | Command |
|---|---|---|
| Go source files | 9 | `git ls-files '*.go' \| wc -l` |
| Go test functions | 12 | `grep -rh "^func Test" backend --include=*_test.go \| wc -l` |
| Dart files (lib + test) | 27 | `git ls-files '*.dart' \| wc -l` |
| Flutter test cases | 12 | `grep -rh "testWidgets\\|test(" apps/mobile/test \| wc -l` |
| SQL migrations | 1 (`001_bootstrap.sql`) | `git ls-files 'backend/migrations/*.sql'` |
| ARB locales | 2 (`my`, `en`) | `ls apps/mobile/lib/l10n/*.arb` |
| `apps/mobile/ios/` | **absent** | `test -d apps/mobile/ios` → NO |
| CI jobs | 3 (`backend`, `mobile`, `security`) | `grep -n "^  [a-z].*:$" .github/workflows/ci.yml` |
| iOS references in CI | 0 | `grep -c "ios\\|xcode\\|TestFlight" .github/workflows/ci.yml` |
| Prototype screens (full HTML) | 21 | `grep -o '<section class="screen' nexus-social-shell-v16.html \| wc -l` |
| `*.min.html` in repo | 0 | `find . -name "*min.html"` |
| `02-DEVELOPMENT.md` in repo | 0 | `find . -name "02-DEVELOPMENT.md"` |

**Verified runs (Android):** CI [48992174636](https://github.com/NexusAppBuilder/nexus-production/actions/runs/48992174636)
on `dc96f3d` and [48993017002](https://github.com/NexusAppBuilder/nexus-production/actions/runs/48993017002)
on `79d6808`, both success; dev APK built locally (169,290,205 B, evidence `phase1-foundation.md`).

## 3. What exists vs what is required for iOS

| Requirement | Exists | Evidence / note |
|---|---|---|
| Flutter project | yes | `apps/mobile`, 27 `.dart` |
| Android target + flavors | yes | `android/app/build.gradle.kts`: dev/stg/prod, suffixes `.dev`/`.stg` |
| iOS target (`ios/Runner.xcodeproj`, `Info.plist`) | **no** | no `ios/` directory |
| iOS flavours (schemes/configurations) | **no** | flavours exist only in Gradle; Xcode schemes needed |
| iOS bundle id | **no** | Android `applicationId` is `mm.nexus.app`; iOS equivalent undecided |
| macOS CI runner + pinned Xcode | **no** | CI is `ubuntu-24.04` only |
| Signing (distribution cert, provisioning, App Store Connect key) | **no** | no Apple account |
| TestFlight / App Store listing | **no** | not started |
| Keychain storage | unknown/unverified | code uses `flutter_secure_storage` defaults; iOS path never executed or tested |
| App Attest | **no** | Play Integrity is also still not implemented (D-023) |
| APNs push | **no** | no push dependency at all |
| Sign in with Apple | **no** | required if Google sign-in is offered (App Store rule 4.8) |
| Privacy manifest (`PrivacyInfo.xcprivacy`) | **no** | required for listed APIs; not created |
| Account deletion path | **no** | App Store rule 5.1.1(v) |
| Store payments (IAP) | **no** | D-021 open; blocks submission on both stores |
| ATS/local network handling | not configured | dev API base is `http://10.0.2.2:8080` (Android emulator); iOS simulator uses `127.0.0.1` and ATS rules differ |

### Android-only assumptions that must not leak into iOS

- `10.0.2.2` is an Android-emulator alias; it is not valid on iOS.
- Flavor suffixes `.dev`/`.stg` are Gradle `applicationIdSuffix`; an iOS build needs explicit
  bundle ids per configuration.
- Keystore defaults in `flutter_secure_storage` v11 are Android-specific; iOS uses Keychain with
  its own accessibility classes.
- Release signing on Android is currently the **debug** key (Phase 14 item); iOS signs nothing.

## 4. Apple prerequisites (owner actions, no code)

| # | Prerequisite | Status | Note |
|---|---|---|---|
| A1 | Apple Developer Program enrollment | **not done** | Organisation enrollment needs a legal entity + D-U-N-S; individual enrollment is faster but ties the account to a person |
| A2 | App Store Connect users/roles + 2FA | **not done** | Needs A1 |
| A3 | Mac or hosted macOS build capacity | **not done** | GitHub macOS runners build unsigned artifacts without a Mac; signing still needs A1 |
| A4 | Distribution certificate + provisioning profile + API key | **not done** | Secrets belong in CI secret storage; never print them |
| A5 | Store metadata: privacy policy URL, support URL, age rating, export compliance | **not done** | Dating pushes the age rating up (17+ App Store / 18+ Play) |
| A6 | Legal: privacy policy, terms, data-deletion process | **not done** | Global expansion adds GDPR/CCPA-class obligations later |

## 5. Cross-platform engineering plan (proposal, ordered)

| Step | Work | Exit evidence |
|---|---|---|
| I1 | `flutter create --platforms=ios` in `apps/mobile`; add Xcode schemes for dev/stg/prod; decide the bundle-id scheme; `Info.plist` config (display name, ATS for local dev only). **No Apple account required.** | `ios/` committed; `flutter build ios --no-codesign --simulator` succeeds on macOS |
| I2 | macOS CI job: pinned Xcode, `flutter pub get`, `gen-l10n`, `analyze --fatal-infos`, `test`, unsigned simulator build. **No Apple account required.** | Green CI run ID on `macos-15` |
| I3 | Apple Developer enrollment (A1–A2); bundle-id registration; signing via App Store Connect API key; provisioning; signed IPA artifact | Account ID recorded (not secrets); signed build uploaded to TestFlight (internal) |
| I4 | Cross-platform security: `IOSOptions` Keychain accessibility, App Attest plan, APNs plan; ATS policy for prod HTTPS only | Code + tests + evidence file |
| I5 | Store readiness: privacy manifest, account deletion, Sign in with Apple, IAP (D-021), screenshots, phased rollout, rollback rehearsal | G-store gate evidence |

**Non-goals for I1–I2:** no UI redesign, no backend change, no migration, no signing, no store
submission. I1–I2 need no Apple account; enrollment begins at I3.

## 6. Global-readiness gaps (Myanmar-first, global-ready)

| Area | Today | Gap to "global-ready" |
|---|---|---|
| Locales | `my`, `en` ARB (key parity tested) | Market list not defined; no RTL/plural audit beyond these two |
| Currency/pricing | MMK rules (10,000 verification, 4/8/15 points pricing) in specs | Currency display and region config must be data, not constants |
| Privacy | Township-level privacy copy (INV-08) | Per-market privacy policy and data-residency decision |
| Devices | One-device rule + 30-day migration (INV-10) | Re-check assumptions for iOS restore-to-new-device behaviour |
| Payments | D-021 open; Play Billing vs App Store IAP | Both stores' rules differ (digital goods) |
| Performance | Android targets only (AGENTS §13) | iOS budgets + named iPhone measurements; crash-free baseline |
| Reliability | WS reconnect design (Phase 4 plan) | iOS background execution limits; APNs vs FCM behaviour |
| Release | APK/AAB + Play | IPA/TestFlight + App Store; version parity and rollback per platform |

## 7. Risks

1. No Apple account blocks I3–I5 (signing, provisioning, TestFlight, store submission). It does
   **not** block I1–I2 (iOS target, unsigned simulator build, macOS CI); enrollment lead time is
   external and unknown until started.
2. Dating + UGC raise App Store review risk (age gating, moderation, reporting). G6 staffing gate
   remains a prerequisite.
3. Store payments (D-021) blocks both stores; unresolved.
4. Signing mistakes are costly to reverse (certificates, bundle ids). Pin the bundle-id scheme
   before the first upload.
5. Hidden Android assumptions (API base, flavors, storage) will surface only when the iOS target
   is actually built — plan for discovery, not a one-day port.
6. macOS CI minutes and Flutter/Xcode version pairing need pinning; a green Ubuntu job proves
   nothing about iOS.

## 8. Explicitly not run / not verified

- No `flutter build ios`, no Xcode, no CocoaPods resolution, no simulator run.
- No device or TestFlight run; no Keychain test; no APNs/App Attest work.
- No App Store Connect call, no signing, no screenshot generation.
- No performance measurement on either platform in this audit.
- The prototype's service integration remains unverified; it is a UI reference only
  (`nexus-social-shell-v16.html`). The `.min.html` variant and `02-DEVELOPMENT.md` are not in this
  repository, so claims derived from them are second-hand.

## 9. Next action

Owner decisions already taken: Myanmar-first, global-ready; recorded via ADR + this audit and
accepted with owner sign-off on 2026-12-12 (`c2e6c61`, CI run `49003347712`); no Apple environment
yet. The next gated step is **I1 (iOS target + unsigned simulator build)**, which needs
no Apple account. **I3 (enrollment, signing, TestFlight) is the first step that requires an account**
and starts only after the owner begins enrollment. All steps require an authorised file list, per
the standing change rules.
