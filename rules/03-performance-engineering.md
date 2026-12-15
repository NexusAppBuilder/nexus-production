# 03 — Performance Engineering

**Rule ID:** `PERF` · **Highest engineering priority** · **Version:** 0.2 · **Status:** `APPROVED` · **Owner:** KOMAW / Owner · **Ratified on:** 2026-12-15

---

## 1. Purpose

Make NEXUS fast, smooth and resource-efficient on real devices, in real networks, on both platforms — and prove it with measurements rather than assertions.

## 2. Scope

App startup, rendering and frame pacing, feed/navigation/scrolling, network and API latency, database query cost, caching and media delivery, memory/CPU/battery, and the profiling and benchmarking that justify every claim. Client and server.

## 3. Program Alignment

| Program item | How this rule serves it |
|---|---|
| Performance First | This rule outranks feature convenience and aesthetic preference in every trade-off |
| Android + iOS | Every target is measured on both platforms; one platform passing is not passing |
| Global Grade | Budgets are enforced in CI, not discovered by users |
| Staged Production | Rollout expands only while measured metrics hold |
| Feature preservation | Optimization must not remove an approved behavior; if it would, that is a decision request |

## 4. Core Principles

1. **Measure, then change.** No optimization without a baseline profile.
2. **Budget per surface.** Every user-visible surface has a latency and frame budget before it is built.
3. **Regress-proof.** A performance win that breaks a feature is a loss.
4. **Both platforms or it is not done.**
5. **Cheap first.** Fix the algorithm and the query before adding infrastructure.
6. **Silence is not speed.** An unmeasured target is `PENDING`, never PASS.

## 5. Mandatory Rules

| ID | Rule |
|---|---|
| `PERF-01` | Every user-visible surface **MUST** have a written budget before implementation: startup, first content, interaction latency, frame time, memory. |
| `PERF-02` | Budget values **MUST** come from an `APPROVED` decision. Where the corpus disagrees, the target **MUST** be marked `PENDING` and the conflict recorded — a number **MUST NOT** be invented. |
| `PERF-03` | Measurement **MUST** use device profiles (low-, mid-, high-range) and real network profiles; emulator-only results **MUST NOT** be reported as device performance. |
| `PERF-04` | Android and iOS **MUST** both be measured for every release candidate. |
| `PERF-05` | Startup **MUST** be decomposed: process start, engine/frame first, first meaningful content, cached-content path. |
| `PERF-06` | UI **MUST** sustain the approved frame rate on the low- and mid-range profiles; janky frames are counted, not estimated. |
| `PERF-07` | Feed, navigation and scrolling **MUST** be profiled per list type (text, single image, carousel), because media layouts dominate cost. |
| `PERF-08` | API latency **MUST** be measured at the edge and in the service, and reported as percentiles, never as a mean. |
| `PERF-09` | Network efficiency **MUST** be designed: payload size, request count, caching headers, image variants, and retry behavior. |
| `PERF-10` | Every new query **MUST** be reviewed with its plan; unindexed scans on user paths are prohibited. |
| `PERF-11` | Caching **MUST** declare key, TTL, invalidation and failure behavior; a cache without invalidation is prohibited. |
| `PERF-12` | Media **MUST** be delivered in sized variants, decoded at display size, and preloaded only within the approved window. |
| `PERF-13` | Memory, CPU and battery **MUST** be checked on a reference device: no unbounded image cache, no background polling without a budget, no wake-lock leaks. |
| `PERF-14` | Optimization **MUST** include a feature-preservation check: the same user outcomes, verified by tests, after the change. |
| `PERF-15` | A performance target **MUST NOT** be marked PASS without an artifact: trace, profile, or benchmark output with device, build SHA and date. |
| `PERF-16` | Budgets **MUST** be enforced in CI where possible (bundle size, cold-start smoke, query-plan check, image-variant check) so regressions fail the build. |

## 6. Implementation Guidance

- **Startup:** defer non-critical initialization off the first frame; load cached content first; avoid synchronous I/O and network on the critical path.
- **Rendering:** const widgets, lazy list builders, image decode at target size, scoped state so one interaction does not rebuild a feed.
- **Lists:** item recycling, preload window of current ± 1–2 items, evict off-screen media, avoid layout thrash from variable-height media.
- **Network:** batch on the contract level, paginate by cursor, compress, cache-control per resource class, exponential backoff with jitter.
- **Database:** index every filter and sort on a user path; review plans for new endpoints; keep transaction scope minimal.
- **Media:** generate variants at upload; serve from the edge; never send full-resolution into a feed.
- **Battery:** batch network and analytics; no polling when a push or subscription exists; honor reduced-motion and background limits.
- **Method:** baseline → profile → change one variable → re-measure → record. Keep the trace files as gate evidence.

## 7. Verification Requirements

| Evidence | Form |
|---|---|
| Baseline profile per surface | trace/screenshot + build SHA + device |
| Budget table | surface × metric × target × measured, both platforms |
| Frame statistics | jank %, long frames, with the list scenario used |
| API percentiles | p50/p95/p99 per route, edge and service |
| Query plans | plan output for each new user-path query |
| Cache design | key/TTL/invalidation table |
| Resource check | memory, CPU, battery on reference device |
| Preservation proof | regression results from rule 05 |
| CI enforcement | job name + link |

## 8. Prohibited Actions

| ID | Prohibited |
|---|---|
| `PERF-P1` | Reporting an unmeasured target as PASS |
| `PERF-P2` | Optimizing without a baseline measurement |
| `PERF-P3` | Tuning the metric instead of the product (e.g. removing real content, shrinking the visible window) |
| `PERF-P4` | Shipping an optimization that breaks or degrades an approved feature |
| `PERF-P5` | Adding a cache, CDN or queue to hide an inefficient design |
| `PERF-P6` | Claiming "fast" from emulator results or a single happy-path run |
| `PERF-P7` | Deferring iOS measurement to a later release |

## 9. Source References

Owner corpus: Location / Nearby (read-path ladder, total read timeout, geospatial query costs); Abuse & Offline-First (local-first reads, outbox); Building Documents v1.0 (feed layouts, carousel rules); Identity v1.2 (startup session check). Program targets: R2 numbered guide (NFR/SLO set) and `NEXUS-BASELINE-v2.0` Rev A §10 `C-04` were conflicting numeric sets → resolved by owner decision `[O]-10` (`RevC.2` §10A, 2026-12-15; copied forward in `rules/OWNER-DECISIONS.md`). Targets are not measurements and a PASS still requires an artifact (`PERF-15`).

## 10. Approval & Change Control

Budget values change only by owner decision; this rule changes only with a version bump. A budget that cannot be measured MUST be replaced by one that can, not silently dropped.

Change log: `0.2` — §9 source reference updated: numeric sets resolved by `[O]-10`; targets only, no PASS without an artifact (`PERF-15`; `rules/OWNER-DECISIONS.md`, 2026-12-15).
