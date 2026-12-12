# NEXUS — ANDROID + iOS PERFORMANCE PLAN

- **Date:** 2026-12-12 · **Code baseline:** `79d6808` (112 tracked files); the audit covers that code
  only. The v4 document set is committed at `d23dd8f` (parent `79d6808`; current local `main` HEAD;
  not pushed); the v6 edits to this plan are **uncommitted**. · **Status:** planning document; **no
  performance measurement exists on either platform.**
- **Rule:** target numbers are not results. Every number below is labelled as target or proposal.
- **Status legend:** VERIFIED · PARTIALLY VERIFIED · NOT VERIFIED · BLOCKED · PROPOSED.

## 1. Current measured position

| Fact | Value | Status |
|---|---|---|
| Android app builds | debug APK, 169,290,205 B | VERIFIED (Phase 1 evidence) |
| Android startup/scroll/feed measured | none | NOT VERIFIED |
| iOS app builds | none | NOT VERIFIED |
| Backend API latency measured | none (probes only) | NOT VERIFIED |
| Server histograms / metrics | none implemented | NOT VERIFIED |
| Load/stress tests | none | NOT VERIFIED |
| Device inventory | none named | BLOCKED (owner input) |

No budget can be declared "met". The only release-relevant performance fact is that nothing has been
measured.

## 2. Targets

### 2.1 Android (approved targets, unmeasured)

Source: `PERFORMANCE-BUDGET.md` / AGENTS §13. These are release targets, not results.

| Metric | Target |
|---|---|
| Cached first feed render | ≤ 500 ms |
| Critical API p95 | ≤ 300 ms |
| Cold app startup | ≤ 2.5 s |
| Warm app startup | ≤ 1.2 s |
| Scroll | 60 FPS on a named low-end Android device |
| Crash-free sessions | ≥ 99.8 % release (halt floor 99.5 %) |
| Thumbnail display | ≤ 1 s on the named network |
| Chat local send feedback | ≤ 100 ms |
| Duplicate messages after retry | 0 |

### 2.2 iOS (proposed — not ratified)

The same thresholds are proposed for parity because no iOS budget exists in any approved document.
They are **PROPOSED** and require owner ratification before they gate a release.

| Metric | Proposed iOS target | Note |
|---|---|---|
| Cold startup | ≤ 2.5 s | parity hypothesis; measure on a named iPhone |
| Warm startup | ≤ 1.2 s | parity hypothesis |
| Scroll | 60 FPS on the oldest supported iPhone | device list TBD |
| Crash-free sessions | ≥ 99.8 % | same floor, separate telemetry |
| API p95 | ≤ 300 ms | shared backend target; report per region |
| Chat local send | ≤ 100 ms | parity |
| Duplicate messages | 0 | idempotency is server-side too |

The iOS minimum deployment target is also undecided; it must be fixed before device selection
(no iOS target exists yet). Android minSdk is 24.

## 3. Measurement protocol (both platforms)

1. **Named device:** exact model, OS build, and storage state, recorded in the evidence file.
2. **Named network:** Wi-Fi and a throttled cellular profile with stated latency/bandwidth.
3. **Named dataset:** seed profile and row counts (no PII). Seeds are currently a stub — Phase 3
   dependency.
4. **Repetition:** at least 5 cold and 5 warm runs; report median and p95, never a best run.
5. **Server timing:** from server-side histograms, not client wall-clock. The server currently has
   no metrics; this must land before the first budget claim.
6. **Separate reports:** Android and iOS results are never merged into one number.

## 4. What to measure, in order

| # | Scenario | Metric | Blocks |
|---|---|---|---|
| P1 | App start (cold/warm) | time to first frame | feed work |
| P2 | Feed first render (cached + network) | render time | G2 |
| P3 | Scroll on low-end devices | FPS, jank frames | G7 |
| P4 | Chat send/ACK under poor network | feedback latency, duplicates | G3 |
| P5 | Media thumbnail load | time to display | G2 |
| P6 | API endpoints | p50/p95/p99 per route | all |
| P7 | Memory/battery over a 10-minute session | peak RSS, battery drain | G7 |
| P8 | Offline → online recovery | queued actions delivered exactly once | G3 |
| P9 | 1,000 concurrent sockets | error rate, delivery latency | G3 |
| P10 | Multi-region latency (if global rollout) | p95 by region | Phase 4/5 |

## 5. Tooling

- Android: Flutter DevTools timeline, Android Studio profiler, `integration_test` traces.
- iOS: Xcode Instruments (Time Profiler, Allocations, Energy), Flutter DevTools.
- Backend: request histograms (to be implemented), pgx query timings, load tool (k6 or equivalent,
  not yet chosen).
- Baseline artifacts stored per commit SHA; no screenshots containing PII.

## 6. CI and release enforcement (proposed)

- Device-lab or self-hosted runs are required; emulators/simulators do not satisfy release budgets.
- A budget miss is a release blocker at G7; it is never waived silently.
- Regression thresholds (e.g., >10 % p95 regression) fail the nightly job once a baseline exists.
- Targets cannot be revised without an owner decision recorded in a decision file.

## 7. Dependencies and risks

| Dependency | Impact |
|---|---|
| Named devices (Android + iPhone) | cannot produce release-grade numbers |
| Seed fixtures | cannot reproduce dataset conditions |
| Server metrics/histograms | API budgets unverifiable |
| iOS target + macOS CI | no iOS measurement at all |
| Product features | feed/chat budgets cannot be tested before they exist |
| Global expansion | new latency regions change the p95 story |

**Verdict:** performance is **NOT VERIFIED** on both platforms; the plan is ready to execute once a
device, a dataset, and (for iOS) a build exist.
