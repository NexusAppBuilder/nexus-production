# PERFORMANCE BUDGET — NEXUS (Phase 0 output)

**Date:** 2026-12-12 · **Source:** `nexus-production` @ `c23120f`
**Status: NOT MEASURED.** There is no application to measure: 0 Go/Dart source, no build artifacts,
no device build. Every target below is an **approved target** copied from AGENTS §13 (release
targets), not a measurement. Nothing in the "Baseline" column is a result — all are "n/a".

---

## 1. Release targets (source: AGENTS §13)

| Metric | Release target | Baseline today |
|---|---|---|
| Cached first feed render | ≤ 500 ms | not measured — no app |
| Critical API p95 | ≤ 300 ms | not measured — no API |
| Cold app startup | ≤ 2.5 s | not measured — no app |
| Warm app startup | ≤ 1.2 s | not measured — no app |
| Scroll | 60 FPS target on low-end Android | not measured — no app |
| Crash-free sessions | ≥ 99.8 % at release (halt floor 99.5 %) | not measured — no telemetry |
| Thumbnail display | ≤ 1 s on a normal test network | not measured — no media pipeline |
| Chat local send feedback | ≤ 100 ms | not measured — no chat |
| Duplicate messages after retry | 0 | not measured — no chat |

---

## 2. Measurement protocol to be used when code exists

From AGENTS §13 — the setup must be named and recorded in the evidence file:

- Named physical Android device (model, OS, build fingerprint).
- Named network profile (Wi-Fi / 4G with latency and bandwidth).
- Named dataset (seed profile and row counts; e.g. `cmd/seed --profile=staging`).
- Cold/warm runs repeated ≥ 5 times; report median and p95, not a single best run.
- API timings from server-side histograms, not client wall-clock guesses.

---

## 3. Budget enforcement

- Budgets become CI/load-test assertions in Phase 7–8; until then they are planning numbers only.
- A missed budget is a release blocker per gate G7; it is never waived silently.
- No budget number may be revised without an owner decision recorded in the guide.

---

## 4. Phase 0 measured facts (the only measured numbers)

| Fact | Value |
|---|---|
| Go packages buildable | 0 |
| Flutter projects analyzable | 0 |
| Test suites executed | 0 |
| CI runs | 0 |

These are capability measurements, not performance measurements.
